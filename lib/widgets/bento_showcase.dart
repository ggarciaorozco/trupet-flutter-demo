import 'package:flutter/material.dart';
import 'modern.dart';

class TruPetBentoShowcase extends StatelessWidget {
  final VoidCallback onPackTap;
  final VoidCallback onDogsTap;
  final VoidCallback onCatsTap;

  const TruPetBentoShowcase({
    super.key,
    required this.onPackTap,
    required this.onDogsTap,
    required this.onCatsTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 700;
        final double tallHeight = isWide ? 340 : 280;

        if (!isWide) {
          return Column(
            children: [
              _BentoImageTile(
                height: 220,
                imageAsset: 'assets/images/tp_pack_x5.jpg',
                label: 'PACK x5',
                title: 'Ahorra combinando tus favoritos',
                onTap: onPackTap,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _BentoImageTile(
                      height: 175,
                      imageAsset: 'assets/images/tp_corazon_pollo_perro.jpg',
                      label: 'PERROS',
                      title: 'Corazón & vísceras',
                      onTap: onDogsTap,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _BentoImageTile(
                      height: 175,
                      imageAsset: 'assets/images/tp_salmon_gato.jpg',
                      label: 'GATOS',
                      title: 'Salmón deshidratado',
                      onTap: onCatsTap,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _BentoMetricStrip(),
            ],
          );
        }

        // Vista escritorio / tablet: Bento asimétrica de 2 columnas
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 6,
                  child: _BentoImageTile(
                    height: tallHeight,
                    imageAsset: 'assets/images/tp_pack_x5.jpg',
                    label: 'EDICIÓN AHORRO',
                    title: 'Arma tu Pack x5\ny combina sabores',
                    onTap: onPackTap,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                      _BentoImageTile(
                        height: (tallHeight - 14) / 2,
                        imageAsset: 'assets/images/tp_corazon_pollo_perro.jpg',
                        label: 'PERROS',
                        title: '100% proteína real',
                        onTap: onDogsTap,
                      ),
                      const SizedBox(height: 14),
                      _BentoImageTile(
                        height: (tallHeight - 14) / 2,
                        imageAsset: 'assets/images/tp_salmon_gato.jpg',
                        label: 'GATOS',
                        title: 'Salmón natural',
                        onTap: onCatsTap,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _BentoMetricStrip(),
          ],
        );
      },
    );
  }
}

class _BentoImageTile extends StatelessWidget {
  final double height;
  final String imageAsset;
  final String label;
  final String title;
  final VoidCallback onTap;

  const _BentoImageTile({
    required this.height,
    required this.imageAsset,
    required this.label,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(imageAsset, fit: BoxFit.cover),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.65),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        color: Color(0xFFE7DFD3),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        height: 1.15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BentoMetricStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: 24,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _MetricItem(value: '100%', label: 'Natural'),
          _MetricItem(value: '0', label: 'Aditivos'),
          _MetricItem(value: '1 toque', label: 'Reordenar'),
        ],
      ),
    );
  }
}

class _MetricItem extends StatelessWidget {
  final String value;
  final String label;
  const _MetricItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: TruPetPalette.forest,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: TruPetPalette.muted,
          ),
        ),
      ],
    );
  }
}