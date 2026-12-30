Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622075;
	b=2fs56ixUc/tA1mmo9G+rfH57zCS2r8jdxePgrWX40BnGq612D3PRs74asPiJPwAiO+Zu
	 Hpj3pknYVJO9j7wRDWPyd53SBRba84RrnFAKv9PeCURm2dyh54HPy45YXTyoBJ2Kl+w/R
	 yEWlBEXV+ZrczgOhRS/d23Rlxku0vd7koWYATQR6qLw1A0AkroON/q5j4G9U3CwdNj2SC
	 ZSBSTZVMm9B1Lsh6BKBnUn6x1eooaCR2xPrl+jnEpU8vFx7xS5YkrSgVMNEojwep16opj
	 Fk8EWb4jrl2iye884m5LfgFbePKwOKYpcohAy32Zt09x2KpYEjz2IsKJ3VbuqQd4IXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QcUj89+kK89UUNo9IDYwRCvUMuX4YxykQSMm1IkUKv8=;
	b=2FTCnaG6qM2x5fz2xkhFYNbnIG8UKe0G8qyRb0IYqeZK4WttM1oL499z9Vl8QpMYBvIA
	 /8aakVh5e2anjWuMSBCR2ZB4YFHAeMpgE3kVcOIeZO2hTPa7/4anUaJ2AGIeWOKJErnBb
	 hHCbDVGLY+s1vgP7tZP63inf5B9scJrCHN+4CtzgL6Xa19dqq5iSb9PShBP6eG/upTyJ4
	 VeU7dtSBbPcNsyH+8I0+cfJUjGxDwSeU30D8I7/ze9KT5zbMnsQgbHTC3NF0Yp05r036X
	 nrAzX4akTpL5CGEkslTQLvf+3dVsxGbaMNZZK8k+s2uNvAGxIgx1E/EQvUns/G/xJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYOHcZKZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEF6606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYOHcZKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF721F000D9;
	Wed, 30 Dec 2026 09:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622075;
	bh=QcUj89+kK89UUNo9IDYwRCvUMuX4YxykQSMm1IkUKv8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KYOHcZKZ5NbIGzfn//HjMhHzW+Xupa/62sIG1tD+UEoDXmGATcozmx++z0QPdUTnG
	 U8y4mr1aJp30LtDJkZhmlohYrDUCI8WKEfxs2nSMXPuaXYidWz22acj2/qQu3HNphG
	 n9d7cCDC7xIs2wl6fe45Q9Bb9N92gx3CRGJpBVaf8ykeaB7IR989k9tLMH7GZOYyq+
	 LIXXQUzsU8z4job3o6dBCgLJ3PGM5RdSaYmL/zN9Spp2qDvlh4gEr5c7l24GIjyzjd
	 bvxS2jof8KWqLuvedVckMqRtH+AdYjyGQkA3w4mNsc83s+AvZu10ofj/gD4Tyw2jNi
	 W5REKC/QxuDHA==
Message-ID: <sashiko-outbox-292570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 1/3] media: i2c: add Y700 S5K4H7 and OV13B10
 sensor driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <179862131139.2440.625485353130738725@163.com>
References: <179862131087.2440.5250241404471846995@163.com>
 <179862131139.2440.625485353130738725@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:14:34 +0000

Thank you for your contribution! Sashiko AI review found 20 potential
issues to consider:
- [High] media: y700-camera: UAF of devm-allocated sensor on unbind with
  open subdev
- [Medium] media: i2c: broken CONFIG_PM=3Dn lifecycle in y700_probe() and
  y700_remove()
- [Medium] media: i2c: OV13B10 0x3813 offset mismatches SGRBG10 Bayer
  format
- [Medium] media: i2c: y700-camera duplicates ov13b10 and claims generic
  DT compatibles
- [Medium] media: y700-camera: y700_apply_controls() writes uncommitted
  ctrl->val
- [Medium] media: y700-camera: system sleep PM ops wipe active stream
  state
- [Medium] media: y700-camera: reset GPIO requested deasserted without
  GPIOLIB dep
- [Medium] media: y700-camera: missing reset assert on clk fail in
  y700_power_on()
- [Medium] media: y700-camera: y700_probe() err_runtime leaks power if
  resumed
- [Medium] media: y700-camera: y700_remove() powers off sensor while
  racing y700_s_ctrl()
- [Medium] media: y700-camera: non-atomic single-byte I2C writes in
  y700_apply_controls()
- [Medium] media: y700-camera: deprecated s_stream and missing V4L2
  camera sensor APIs
- [Low] media: i2c: VIDEO_Y700_CAMERA missing GPIOLIB dependency and
  misordered
- [Low] media: i2c: missing DT binding schemas for samsung,s5k4h7 and
  ovti,ov13b10
- [Low] media: y700-camera: commit message contradicts y700_remove() PM
  order
- [Low] media: y700-camera: dangling doc refs, dead macro, and chip ID
  mismatch
- [Low] media: y700-camera: -EPROBE_DEFER on missing OF endpoint and
  dev_err() spam
- [Low] media: y700-camera: ignored y700_stop_streaming() error in
  y700_set_stream()
- [Low] media: y700-camera: missing mutex_destroy() for s->lock in probe
  and remove
- [Low] media: y700-camera: S5K4H7 chip ID check disabled in
  y700_identify()
--

commit ff18a394fa0b716e6a743c15e35a196f0c95f001
Author: River Zhou <riverzhou2000@163.com>

media: i2c: add Y700 S5K4H7 and OV13B10 sensor driver

This commit adds a DT-based V4L2 I2C sensor driver for the S5K4H7 front and
OV13B10 rear cameras on the Lenovo Legion Y700 Gen1 (TB-9707F), using stock
register tables with exposure and analog gain controls.

> sensor mutex, and removal powers off an active sensor before disabling
> runtime PM.

[Severity: Low]
Does the commit message contradict y700_remove()?

y700_remove() calls pm_runtime_disable() before checking
!pm_runtime_status_suspended() and calling y700_power_off().  Disabling
runtime PM first is the safer order to avoid racing with runtime PM
callbacks, so the commit message should match the code.

> diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
> index 25fca08fcaab7..c9729c4234820 100644
> --- a/drivers/media/i2c/Kconfig
> +++ b/drivers/media/i2c/Kconfig
> @@ -891,6 +891,15 @@ config VIDEO_S5K6A3
>  	  This is a V4L2 sensor driver for Samsung S5K6A3 raw
>  	  camera sensor.
> =20
> +config VIDEO_Y700_CAMERA
> +	tristate "Lenovo Legion Y700 (TB-9707F) S5K4H7 and OV13B10 sensors"
> +	depends on I2C && OF

[Severity: Low]
Should VIDEO_Y700_CAMERA depend on GPIOLIB and allow COMPILE_TEST?

y700_get_resources() requires the reset GPIO and rejects NULL with -EINVAL,
so building with CONFIG_GPIOLIB=3Dn compiles a driver whose probe always
fails.  The I2C dependency is also redundant inside VIDEO_CAMERA_SENSOR,
and both the Kconfig entry and the drivers/media/i2c/Makefile entry are
placed out of alphabetical order.

> diff --git a/drivers/media/i2c/y700-camera-regs.h b/drivers/media/i2c/y70=
0-camera-regs.h
> new file mode 100644
> index 0000000000000..f7ae6c6784c6f
> --- /dev/null
> +++ b/drivers/media/i2c/y700-camera-regs.h
> @@ -0,0 +1,289 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Register tables generated from the stock TB-9707F camera modules:
> + *   qtech_s5k4h7.bin and TXD_ov13b10.bin (ZUI 15.0.418, vendor.img).
> + * Only verified register writes (16-bit address, 8-bit data) are kept.
> + * The two address-zero entries in the S5K4H7 template are not emitted.
> + * Do not edit by hand; regenerate with scripts/gen-y700-camera-tables.p=
y.
> + */

[Severity: Low]
This comment refers to scripts/gen-y700-camera-tables.py, and the header
comment in y700-camera.c refers to docs/camera-bringup.md, neither of which
exists in the kernel tree.

In y700-camera.c, Y700_SENSOR_WIDTH is an unused macro, and the dev_info()
call at the end of y700_probe() is missing a trailing newline.

[ ... ]

> +	{ 0x3811, 0x0f },
> +	{ 0x3813, 0x08 },
> +	{ 0x3814, 0x01 },
> +	{ 0x3815, 0x01 },
> +	{ 0x3816, 0x01 },
> +	{ 0x3817, 0x01 },
> +	{ 0x3820, 0x88 },

[Severity: Medium]
Does setting OV13B10 register 0x3813 to 0x08 mismatch the advertised
MEDIA_BUS_FMT_SGRBG10_1X10 format?

Both ov13b10_init and ov13b10_mode0 program the same crop and unflipped
orientation registers as drivers/media/i2c/ov13b10.c, where the 4208x3120
mode uses odd 0x3813 =3D 0x09 for SGRBG10 (and ov13b10_set_ctrl_vflip()
decrements 0x3813 by 1 to flip vertical Bayer row parity).  Using even
0x08 shifts the readout window by one row to SBGGR10, causing downstream
ISP or demosaicing pipelines to produce wrong colors.

> diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-cam=
era.c
> new file mode 100644
> index 0000000000000..b2f74ecf9dec9
> --- /dev/null
> +++ b/drivers/media/i2c/y700-camera.c

[ ... ]

> +	gpiod_set_value_cansleep(s->reset, 0);
> +	usleep_range(10000, 10500);
> +
> +	ret =3D clk_prepare_enable(s->mclk);
> +	if (ret)
> +		goto sk_err_vdig;
> +	usleep_range(10000, 10500);
> +
> +	return 0;
> +
> +sk_err_vdig:
> +	regulator_disable(s->supplies[1].consumer);
> +sk_err_vana:
> +	regulator_disable(s->supplies[0].consumer);
> +sk_err_vio:
> +	regulator_disable(s->supplies[2].consumer);
> +	return ret;

[Severity: Medium]
Does the S5K4H7 error path in y700_power_on() leave s->reset deasserted
while powering down the rails?

If clk_prepare_enable(s->mclk) fails after reset was released, sk_err_vdig
disables all three supplies without re-asserting s->reset to 1 (unlike
y700_power_off()), violating the power-down sequence and risking
back-powering an unpowered sensor.

[ ... ]

> +			ret =3D y700_write(s, 0x0204, gain >> 8);
> +			if (ret)
> +				return ret;
> +			ret =3D y700_write(s, 0x0205, gain & 0xff);
> +			if (ret)
> +				return ret;
> +		}
> +		ret =3D y700_write(s, 0x0202, exposure >> 8);
> +		if (ret)
> +			return ret;
> +		return y700_write(s, 0x0203, exposure & 0xff);
> +	}
> +
> +	if (s->exposure) {
> +		u32 exposure =3D clamp_t(u32, s->exposure->val, 4, 3180);
> +		u8 bytes[3] =3D { exposure >> 16, exposure >> 8, exposure };
> +		u8 i;
> +
> +		for (i =3D 0; i < ARRAY_SIZE(bytes); i++) {
> +			ret =3D y700_write(s, 0x3500 + i, bytes[i]);
> +			if (ret)
> +				return ret;
> +		}
> +	}
> +
> +	if (s->analog_gain) {
> +		u32 gain =3D (u32)s->analog_gain->val << 1;
> +
> +		ret =3D y700_write(s, 0x3508, gain >> 8);
> +		if (ret)
> +			return ret;
> +		ret =3D y700_write(s, 0x3509, gain & 0xff);

[Severity: Medium]
Can splitting multi-byte exposure and gain writes into separate 1-byte I2C
transactions cause frame-boundary register tearing?

y700_apply_controls() is called live while streaming via y700_s_ctrl() and
updates 16-bit and 24-bit registers one byte at a time without multi-byte
burst transfers or grouped parameter hold.  If a frame boundary falls
between the high and low byte writes (for example transitioning from 0x00ff
to 0x0100), the sensor can latch a torn value like 0x01ff or 0x0000 and
produce a single-frame brightness glitch.

[ ... ]

> +	} else {
> +		y700_stop_streaming(s);
> +		pm_runtime_put(s->dev);
> +	}

[Severity: Low]
Should y700_set_stream() propagate the return value of
y700_stop_streaming()?

Neither y700_stop_streaming() nor y700_write() logs I2C failures, and
call_s_stream() in v4l2-subdev.c relies on a negative return from
s_stream(sd, 0) to log "disabling streaming failed".

[ ... ]

> +static const struct v4l2_subdev_video_ops y700_video_ops =3D {
> +	.s_stream =3D y700_set_stream,
> +};

[Severity: Medium]
Should this new driver implement enable_streams and disable_streams instead
of the deprecated v4l2_subdev_video_ops.s_stream?

New camera sensor drivers are expected to use enable_streams/disable_streams
with v4l2_subdev_s_stream_helper and active state via
v4l2_subdev_init_finalize() and internal_ops.init_state rather than manual
.open handling.  y700_init_controls() also omits v4l2_fwnode_device_parse()
and v4l2_ctrl_new_fwnode_properties() for sensor orientation and rotation,
and y700_probe() calls v4l2_async_register_subdev() instead of
v4l2_async_register_subdev_sensor().

[ ... ]

> +static int y700_s_ctrl(struct v4l2_ctrl *ctrl)
> +{
> +	struct y700_sensor *s =3D container_of(ctrl->handler, struct y700_senso=
r,
> +					     ctrl_handler);
> +	int ret;
> +
> +	if (pm_runtime_get_if_in_use(s->dev) <=3D 0)
> +		return 0;
> +	ret =3D y700_apply_controls(s);
> +	pm_runtime_put(s->dev);
> +	return ret;
> +}

[Severity: Medium]
Can y700_apply_controls() program uncommitted scratch values from ctrl->val
into hardware?

V4L2 core aliases ctrl->p_new to &ctrl->val and overwrites it during
read-only VIDIOC_G_EXT_CTRLS (MIN/MAX/DEF) queries or VIDIOC_TRY_EXT_CTRLS
without restoring ctrl->cur.val.  Because y700_s_ctrl() ignores ctrl->id
and y700_apply_controls() writes both s->exposure->val and
s->analog_gain->val (and y700_start_streaming() calls it directly instead
of __v4l2_ctrl_handler_setup()), an unrelated control update or stream
start will program the scratch value into the sensor while VIDIOC_G_CTRL
still reports the old committed value.

y700_s_ctrl() should switch on ctrl->id to program only the updated
control, and y700_start_streaming() should use
__v4l2_ctrl_handler_setup().

[ ... ]

> +	ep =3D fwnode_graph_get_next_endpoint(dev_fwnode(s->dev), NULL);
> +	if (!ep)
> +		return -EPROBE_DEFER;

[Severity: Low]
Should y700_check_hwcfg() return -EINVAL or -ENXIO instead of -EPROBE_DEFER
when no endpoint is found?

Because this is an OF-only driver with static DT graph nodes, a missing
endpoint is permanent and deferring causes repeated probe retries;
y700_probe() also logs the return value with dev_err() instead of
dev_err_probe(), spamming error messages on every retry.

[ ... ]

> +	s->reset =3D devm_gpiod_get_optional(s->dev, "reset", GPIOD_OUT_LOW);
> +	if (IS_ERR(s->reset))
> +		return dev_err_probe(s->dev, PTR_ERR(s->reset),
> +				     "failed to get reset GPIO\n");
> +	if (!s->reset)
> +		return dev_err_probe(s->dev, -EINVAL, "missing reset GPIO\n");

[Severity: Medium]
Does requesting s->reset with GPIOD_OUT_LOW deassert reset while the sensor
power rails are off?

y700_power_on() and y700_power_off() treat logical 1 as asserted reset and
logical 0 as released.  Requesting GPIOD_OUT_LOW drives reset deasserted
before regulators are enabled (and leaves it deasserted if regulator
acquisition defers or fails), risking back-powering an unpowered sensor;
this should use devm_gpiod_get(s->dev, "reset", GPIOD_OUT_HIGH) with
depends on GPIOLIB in Kconfig.

[ ... ]

> +	if (s->variant->check_chip_id && id !=3D s->variant->chip_id) {
> +		dev_err(s->dev, "%s: unexpected chip ID 0x%06x (expected 0x%06x)\n",
> +			s->variant->name, id, s->variant->chip_id);
> +		return -ENODEV;
> +	}
> +
> +	/* The S5K4H7 module carries two stock values at register 0x0000
> +	 * (0x12 and 0x48) which are not treated as a validated ID yet.
> +	 */
> +	if (at_probe && !s->variant->check_chip_id)
> +		dev_info(s->dev, "%s: probe ID recorded for bring-up\n",
> +			 s->variant->name);

[Severity: Low]
Why is chip ID validation disabled for S5K4H7?

y700_variants[Y700_S5K4H7] sets check_chip_id =3D false without defining
chip_id, so y700_identify() accepts any 16-bit value at 0x0000 (including
0x0000 or 0xffff) and logs a bring-up message with an always-true at_probe
parameter, which also contradicts the commit message statement that both
sensors probe with the expected chip IDs.

[ ... ]

> +	s =3D devm_kzalloc(dev, sizeof(*s), GFP_KERNEL);
> +	if (!s)
> +		return -ENOMEM;

[Severity: High]
Does allocating struct y700_sensor with devm_kzalloc() cause a
use-after-free when the driver is unbound while /dev/v4l-subdevX is open?

y700_probe() sets V4L2_SUBDEV_FL_HAS_DEVNODE without implementing
v4l2_subdev_internal_ops.release.  If the device is unbound while userspace
holds an open file descriptor on the subdev node, y700_remove() frees
ctrl_handler and devres frees s immediately; when the fd is later closed,
subdev_close() and v4l2_subdev_release() dereference freed sd->internal_ops
and sd->owner and write sd->devnode =3D NULL into freed slab memory.

Subdevices exposing a device node should allocate the embedding struct with
kzalloc() and free it (along with ctrl_handler) from
v4l2_subdev_internal_ops.release.

[ ... ]

> +	mutex_init(&s->lock);

[Severity: Low]
Should s->lock be initialized with devm_mutex_init() or destroyed with
mutex_destroy(&s->lock) on probe error paths and in y700_remove()?

v4l2_ctrl_handler_free() only destroys its internal hdl->_lock, not the
driver-supplied hdl->lock, so s->lock is never destroyed before devres
frees struct y700_sensor, bypassing CONFIG_DEBUG_MUTEXES diagnostics.

[ ... ]

> +	ret =3D y700_identify(s, true);
> +	y700_power_off(dev);
> +	powered =3D false;

[Severity: Medium]
Does powering off the sensor unconditionally in y700_probe() break the
driver when CONFIG_PM is disabled?

VIDEO_Y700_CAMERA does not depend on PM, and with CONFIG_PM=3Dn
pm_runtime_resume_and_get() returns 0 without calling y700_power_on(), so
streaming start and control writes perform I2C transfers against an
unpowered sensor.  In addition, pm_runtime_status_suspended() always
returns false under CONFIG_PM=3Dn, causing y700_remove() to call
y700_power_off() a second time and underflow clock and regulator enable
counts.

Either add depends on PM to VIDEO_Y700_CAMERA, or leave the sensor powered
on at the end of probe with pm_runtime_set_active(), pm_runtime_enable(),
and pm_runtime_idle().

[ ... ]

> +	pm_runtime_set_suspended(dev);
> +	pm_runtime_enable(dev);
> +
> +	ret =3D v4l2_async_register_subdev(&s->sd);
> +	if (ret)
> +		goto err_runtime;
> +
> +	dev_info(dev, "registered %s (%ux%u@%llu link)", s->variant->name,
> +		 s->mode->width, s->mode->height, s->mode->link_freq);
> +	return 0;
> +
> +err_runtime:
> +	pm_runtime_disable(dev);
> +err_controls:
> +	if (ctrl_ready)
> +		v4l2_ctrl_handler_free(&s->ctrl_handler);
> +err_handler:
> +	if (pads_ready)
> +		media_entity_cleanup(&s->sd.entity);
> +	if (powered)
> +		y700_power_off(dev);
> +	return ret;

[Severity: Medium]
Can the err_runtime unwind path leak enabled MCLK and regulator references
if runtime PM resumes the device before v4l2_async_register_subdev() fails?

Once pm_runtime_enable(dev) runs, sysfs power/control or async notifier
callbacks can resume the sensor via y700_power_on().  On failure,
err_runtime disables runtime PM without checking
!pm_runtime_status_suspended(dev) to power off the sensor and reset runtime
status, and the local powered flag is always false at that point.

[ ... ]

> +static void y700_remove(struct i2c_client *client)
> +{
> +	struct v4l2_subdev *sd =3D i2c_get_clientdata(client);
> +	struct y700_sensor *s =3D to_y700(sd);
> +
> +	v4l2_async_unregister_subdev(sd);
> +	pm_runtime_disable(s->dev);
> +	if (!pm_runtime_status_suspended(s->dev)) {
> +		y700_power_off(s->dev);
> +		pm_runtime_set_suspended(s->dev);
> +	}
> +	media_entity_cleanup(&sd->entity);
> +	v4l2_ctrl_handler_free(&s->ctrl_handler);
> +}

[Severity: Medium]
Can y700_remove() power off the sensor while an in-flight VIDIOC_S_CTRL
ioctl is still writing I2C registers in y700_s_ctrl()?

v4l2_async_unregister_subdev() does not wait for already-executing subdev
ioctls, and pm_runtime_disable() only waits for active suspend/resume
transitions, not for pm_runtime_get_if_in_use() holders:

CPU0                              CPU1
VIDIOC_S_CTRL
  mutex_lock(&s->lock)
  y700_s_ctrl()
    pm_runtime_get_if_in_use()
    y700_apply_controls()
      i2c_transfer() ...
                                  y700_remove()
                                    v4l2_async_unregister_subdev()
                                    pm_runtime_disable()
                                    y700_power_off()  <-- cuts power
      i2c_transfer()  <-- fails
    pm_runtime_put()
  mutex_unlock(&s->lock)
                                    v4l2_ctrl_handler_free()

Calling media_entity_cleanup() and v4l2_ctrl_handler_free() before
pm_runtime_disable() and y700_power_off() acquires s->lock and drains
in-flight control updates before cutting power.

[ ... ]

> +static DEFINE_RUNTIME_DEV_PM_OPS(y700_pm_ops, y700_suspend, y700_resume,=
 NULL);

[Severity: Medium]
Does DEFINE_RUNTIME_DEV_PM_OPS() break active streaming across system
suspend and resume?

DEFINE_RUNTIME_DEV_PM_OPS() installs pm_runtime_force_suspend and
pm_runtime_force_resume as system sleep callbacks.  Entering system suspend
while streaming calls y700_power_off() without stopping the stream, wiping
all sensor registers; on resume, y700_power_on() leaves the sensor
uninitialized in standby while CAMSS still considers streaming active,
permanently stalling capture.  Use RUNTIME_PM_OPS instead.

[ ... ]

> +static const struct of_device_id y700_of_match[] =3D {
> +	{ .compatible =3D "samsung,s5k4h7", .data =3D &y700_variants[Y700_S5K4H=
7] },
> +	{ .compatible =3D "ovti,ov13b10", .data =3D &y700_variants[Y700_OV13B10=
] },
> +	{ }
> +};

[Severity: Medium]
Should a board-specific combined driver claim generic chip-level DT
compatibles and duplicate drivers/media/i2c/ov13b10.c?

Binding samsung,s5k4h7 and ovti,ov13b10 here with hardcoded 24 MHz MCLK,
4 data lanes, and Y700-specific modes collides with other DT boards and
blocks adding DT support to drivers/media/i2c/ov13b10.c.  Contrary to the
commit message, ov13b10_get_pm_resources() in ov13b10.c already acquires
the same reset GPIO, clock, and dovdd/avdd/dvdd supplies; OV13B10 DT,
24 MHz MCLK, and 528 MHz link support should extend ov13b10.c, and S5K4H7
should be a separate generic sensor driver.

[Severity: Low]
Are DT binding schemas missing for samsung,s5k4h7 and ovti,ov13b10?

No YAML binding files exist under Documentation/devicetree/bindings/ for
either compatible string or the DT properties consumed by this driver,
leaving the DT ABI undocumented and preventing dtbs_check validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179862131087.2440.5=
250241404471846995@163.com?part=3D1
