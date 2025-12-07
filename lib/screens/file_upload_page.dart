import 'package:flutter/material.dart';
import 'package:file_selector/file_selector.dart';
import '../services/api_service.dart';
import '../widgets/custom_snackbar.dart';
import '../utils/file_utils.dart';
import 'files_list_page.dart';

class FileUploadPage extends StatefulWidget {
  const FileUploadPage({super.key});
  @override
  State<FileUploadPage> createState() => _FileUploadPageState();
}

class _FileUploadPageState extends State<FileUploadPage>
    with SingleTickerProviderStateMixin {
  String? selectedFileType;
  XFile? selectedFile;
  bool isUploading = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final typeGroup = XTypeGroup(
      label: 'files',
      extensions: ['txt', 'csv', 'xml', 'xlsx'],
    );
    final file = await openFile(acceptedTypeGroups: [typeGroup]);
    if (file != null) setState(() => selectedFile = file);
  }

  Future<void> _uploadFile() async {
    if (selectedFileType == null || selectedFile == null) {
      CustomSnackbar.show(context, 'Please select both file type and file',
          isError: true);
      return;
    }

    setState(() => isUploading = true);

    try {
      final success = await ApiService.uploadFile(selectedFileType!, selectedFile!);
      if (success) {
        CustomSnackbar.show(context, 'File uploaded successfully!');
        await Future.delayed(const Duration(milliseconds: 500));
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FilesListPage()),
          );
        }
      } else {
        CustomSnackbar.show(context, 'Upload failed', isError: true);
      }
    } catch (e) {
      CustomSnackbar.show(context, 'Error: ${e.toString()}', isError: true);
    }

    setState(() => isUploading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey.shade800,
        title: const Text(
          'Upload Data File',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        centerTitle: true,
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FilesListPage()),
            ),
            icon: const Icon(Icons.list_rounded),
            label: const Text('View Files'),
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 32),
                  _buildUploadForm(),
                  const SizedBox(height: 24),
                  Text(
                    'Your files are securely uploaded',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade400, Colors.blue.shade600],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade200.withOpacity(0.5),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const Icon(
        Icons.cloud_upload_rounded,
        size: 48,
        color: Colors.white,
      ),
    );
  }

  Widget _buildUploadForm() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildFileTypeDropdown(),
          const SizedBox(height: 32),
          _buildFilePicker(),
          const SizedBox(height: 32),
          _buildUploadButton(),
        ],
      ),
    );
  }

  Widget _buildFileTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'File Type',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selectedFileType != null
                  ? Colors.blue.shade300
                  : Colors.grey.shade200,
              width: 1.5,
            ),
          ),
          child: DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            ),
            hint: Text(
              'Select file type',
              style: TextStyle(color: Colors.grey.shade400),
            ),
            value: selectedFileType,
            icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade600),
            dropdownColor: Colors.white,
            items: ['txt', 'csv', 'xml', 'xlsx']
                .map((e) => DropdownMenuItem(
              value: e,
              child: Row(
                children: [
                  Icon(
                    FileUtils.getFileIcon(e),
                    size: 20,
                    color: FileUtils.getFileColor(e),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    e.toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ))
                .toList(),
            onChanged: (val) => setState(() => selectedFileType = val),
          ),
        ),
      ],
    );
  }

  Widget _buildFilePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select File',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: _pickFile,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: selectedFile != null
                  ? Colors.blue.shade50
                  : Colors.grey.shade50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: selectedFile != null
                    ? Colors.blue.shade300
                    : Colors.grey.shade300,
                width: 2,
              ),
            ),
            child: selectedFile != null
                ? _buildSelectedFile()
                : _buildEmptyFilePicker(),
          ),
        ),
      ],
    );
  }

  Widget _buildSelectedFile() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.insert_drive_file,
            color: Colors.blue.shade700,
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                selectedFile!.name,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                  color: Colors.grey.shade800,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                'Tap to change',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
              ),
            ],
          ),
        ),
        Icon(Icons.edit_outlined, color: Colors.blue.shade400),
      ],
    );
  }

  Widget _buildEmptyFilePicker() {
    return Column(
      children: [
        Icon(Icons.upload_file_rounded, size: 48, color: Colors.grey.shade400),
        const SizedBox(height: 12),
        Text(
          'Click to browse files',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'TXT, CSV, XML, XLSX',
          style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
        ),
      ],
    );
  }

  Widget _buildUploadButton() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 56,
      child: ElevatedButton(
        onPressed: (isUploading ||
            selectedFile == null ||
            selectedFileType == null)
            ? null
            : _uploadFile,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue.shade600,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.grey.shade300,
          disabledForegroundColor: Colors.grey.shade500,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: isUploading
            ? const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2.5,
              ),
            ),
            SizedBox(width: 16),
            Text(
              'Uploading...',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        )
            : const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_upload_rounded),
            SizedBox(width: 12),
            Text(
              'Upload File',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}