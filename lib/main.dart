      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Export settings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Choose a target resolution for your future render pipeline.', style: TextStyle(color: Colors.white60, fontSize: 12)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: ['1080p', '2K', '4K', '8K'].map((value) => ChoiceChip(
                  label: Text(value),
                  selected: resolution == value,
                  onSelected: (_) => setSheetState(() => resolution = value),
                )).toList(),
              ),
              const SizedBox(height: 12),
              Text('Selected: $resolution', style: const TextStyle(color: cyan, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Export rendering is not implemented in this starter build. Selecting 4K/8K does not itself upscale or add detail to the source video.',
                  style: TextStyle(fontSize: 11, color: Colors.white54)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToolData {
  final String name;
  final IconData icon;
  const _ToolData(this.name, this.icon);
}
