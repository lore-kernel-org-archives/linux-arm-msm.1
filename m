Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621306;
	b=SU/4XOJBEzX4Fe4Z2Atg0j238Kjr3jwRnd7ZOWWBtAcNWcRiYLWlWidu+/u2pU68ukiZ
	 cdbjjFCbipyZVuWLSBgyMENOb8rELlqxb2GF70ihFCoiR95mNfh7/fxsaxcqnrcefnBZc
	 NexLVhtMdI6krlUZAR28DFqJvxYQd5GVLCwxMj+Rhg6lJQ13CHCGmUK2/svrMENCX5Rm4
	 JUzvozkBn07tpuVIOZWvFHDv3y57DPwDeHZY0sSj2XFxxOS1k/KrGe+a1QqSshF3ZwSnN
	 DnRcgm/d0nKOcfYZaC3AYGaSwEoT/FkYCRR051hp0K9mwenvmXoPVu1ubEaVJKvlS9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cokov/zlRSNCv6SkB0tZvMQQVjjuiWkYNUh7t/q5YWE=;
	b=fiqG3PwHMpJ0WTdO77RbgwrG3h1n4NJgiurqmRP/nI3f81Q527iUsSSpiGeXeRkd+Bz+
	 3kpYIwxSzU+h8N63QxjrjyuwkgeA3fPtiKDR3QS09nBXIo1q/NaR6G8CPRhK4RnKILx8G
	 u6ZGS7HJ7/D1gc2sIh5G2XDmrjafRFT1gJXJ32uPaTWqcw4VXQk5AlEdGunCwn//V08Bv
	 Odr0X+2ET1QstLMDNDg6leSgHKmRI6H/1ecVfq5D/KS644kQvo45yW34kh2txynuW/sbl
	 7uDAPkVsiBKb+sb9mOw4OFA38v1ySzOk3KD1qwMIp7stKfqLP7XgJStuiBinlRyI16w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aox67rQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F86606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aox67rQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6C41F000D9;
	Wed, 30 Dec 2026 09:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621306;
	bh=cokov/zlRSNCv6SkB0tZvMQQVjjuiWkYNUh7t/q5YWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aox67rQ1wDg1zlZIA+MzRSSUweoeX9Rst4czJrzULLhC/iyjJWXIb73KRZ0Tc/re6
	 w3hdOeP78O5ci//JEm9oDYjUj+fqAywCXi7CztvJ52LiKnbPYSOpAn0LwR/LSe6SyP
	 seMFzvtICgNiLEkTcmN9LZsbEBT4t8ITwJcdApsYNkdse+uAZRBvFwH88osmb8Ffje
	 jrcNt6RaDcg2QdzD+ER02CySAWN43WtquGqUApIQWBpkI3zlwGgs8p5G3bG49/1UCa
	 ObfaU4BLovS08qmh1cqGxs6v/E6t8Q1J7ZoMeiVrxN8NnQbMDCUcepTnDFSztIaBox
	 86s4PR+89ARgw==
Message-ID: <sashiko-outbox-292540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 2/3] media: i2c: y700-camera: add GT9768 VCM
 power and focus control
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <179862046646.17944.1751877633616377111@163.com>
References: <179862046336.17944.16775023229569004881@163.com>
 <179862046646.17944.1751877633616377111@163.com>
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
Date: Wed, 30 Dec 2026 09:01:45 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] media: i2c: missing shared lock between y700_set_stream() and
  y700_s_ctrl()
- [High] media: i2c: y700_apply_controls() uses staging ctrl->val and
  couples VCM errors
- [Medium] media: i2c: raw I2C writes to unclaimed 0x0c address in
  y700_write_addr()
- [Medium] media: i2c: unconditional VAF and VCM init breaks
  ovti,ov13b10 DT compatibility
- [Medium] media: i2c: embed GT9768 VCM in sensor subdev instead of
  separate lens driver
- [Medium] media: i2c: y700_probe() leaves sensor and VAF powered off
  when CONFIG_PM=3Dn
- [Medium] media: i2c: y700_remove() leaks enabled regulators and mclk
  on active unbind
- [Medium] media: i2c: y700-camera: redundant VCM writes/sleeps in
  y700_apply_controls()
- [Medium] media: i2c: y700-camera: abrupt VAF power-off without GT9768
  ramp/power-down
- [Low] media: i2c: y700-camera: non-atomic GT9768 DAC write in
  y700_apply_controls()
--

commit 615ec320770884bd2887a684465ad16244973acd
Author: River Zhou <riverzhou2000@163.com>

media: i2c: y700-camera: add GT9768 VCM power and focus control

This commit adds VAF regulator control, GT9768 register initialization,
and a V4L2_CID_FOCUS_ABSOLUTE control for the voice-coil motor on the
OV13B10 variant of y700-camera.

> diff --git a/drivers/media/i2c/y700-camera.c b/drivers/media/i2c/y700-cam=
era.c
> index c2acf44dca436..5eaf5fc290ece 100644
> --- a/drivers/media/i2c/y700-camera.c
> +++ b/drivers/media/i2c/y700-camera.c

[ ... ]

> @@ -173,6 +175,59 @@ static int y700_write(struct y700_sensor *s, u16 reg=
, u8 value)
>  	return 0;
>  }
> =20
> +/* 1-byte register address devices on the same CCI bus (GT9768 VCM). */
> +static int y700_write_addr(struct y700_sensor *s, u16 addr, u8 reg, u8 v=
alue)
> +{
> +	struct i2c_client *client =3D s->client;
> +	u8 buf[2] =3D { reg, value };
> +	struct i2c_msg msg =3D {
> +		.addr =3D addr,
> +		.flags =3D 0,
> +		.len =3D sizeof(buf),
> +		.buf =3D buf,
> +	};
> +	int ret;
> +
> +	ret =3D i2c_transfer(client->adapter, &msg, 1);
> +	if (ret < 0)
> +		return ret;
> +	return ret =3D=3D 1 ? 0 : -EIO;
> +}

[Severity: Medium]
Should y700_write_addr() reserve address 0x0c through the I2C core instead
of issuing raw transfers on client->adapter?

y700_of_match binds to the generic ovti,ov13b10 compatible string, so
there is no guarantee a GT9768 owns 0x0c on every board.  Bypassing
i2c_new_ancillary_device() or a dedicated I2C client skips
i2c_check_addr_busy() and lets stream start or V4L2_CID_FOCUS_ABSOLUTE
corrupt another device bound to 0x0c on the same bus.

[ ... ]

> @@ -219,11 +274,22 @@ static int y700_power_on(struct device *dev)
>  		if (ret)
>  			goto ov_err_vio;
> =20
> +		/*
> +		 * The GT9768 VCM shares the I2C bus with the OV13B10.
> +		 * Enable VAF after MCLK and before releasing reset.
> +		 */
> +		if (s->vaf) {
> +			ret =3D regulator_enable(s->vaf);
> +			if (ret)
> +				goto ov_err_clk;
> +		}
>  		usleep_range(10000, 10500);
>  		gpiod_set_value_cansleep(s->reset, 0);
>  		usleep_range(2000, 2500);
>  		return 0;

[Severity: Medium]
Will s->vaf and the sensor ever be powered back on when CONFIG_PM=3Dn?

VIDEO_Y700_CAMERA does not depend on PM, yet y700_probe() powers everything
off via y700_power_off() and relies on pm_runtime_resume_and_get() to call
y700_power_on().  With CONFIG_PM=3Dn, pm_runtime_resume_and_get() is a no-op
and pm_runtime_get_if_in_use() returns 1, so streaming and control writes
hit unpowered hardware.

Either VIDEO_Y700_CAMERA should depend on PM, or y700_probe() should keep
the device powered with pm_runtime_set_active() and pm_runtime_idle().

[ ... ]

> @@ -273,6 +339,8 @@ static int y700_power_off(struct device *dev)
>  		gpiod_set_value_cansleep(s->reset, 1);
>  		usleep_range(2000, 2500);
>  		clk_disable_unprepare(s->mclk);
> +		if (s->vaf)
> +			regulator_disable(s->vaf);
>  		regulator_disable(s->supplies[2].consumer);
>  		regulator_disable(s->supplies[1].consumer);
>  		regulator_disable(s->supplies[0].consumer);

[Severity: Medium]
Does disabling s->vaf directly in y700_power_off() cut power while the
GT9768 voice coil is still energized?

V4L2_CID_FOCUS_ABSOLUTE defaults to 0x200 and ranges up to 1023, while
y700_stop_streaming() only puts the OV13B10 into standby before
pm_runtime_put() powers off VAF.  Dropping VAF abruptly slams the lens
carrier into its mechanical stop, and if the rail is shared with another
active consumer the GT9768 keeps driving coil current while idle.

Mainline VCM drivers such as dw9768_release() ramp the DAC down to zero
and enter hardware power-down mode before disabling the supply.

[Severity: Medium]
Can y700_remove() leak enabled s->vaf, supplies, and s->mclk if the device
is unbound while active?

y700_remove() calls pm_runtime_disable(s->dev) without checking
!pm_runtime_status_suspended(s->dev) to call y700_power_off().  Because
pm_runtime_disable() does not run the runtime suspend callback, devres
frees s->vaf and s->supplies[] while enabled, triggering
WARN_ON(regulator->enable_count) in _regulator_put().

[ ... ]

> @@ -362,6 +430,19 @@ static int y700_apply_controls(struct y700_sensor *s)
>  			return ret;
>  	}
> =20
> +	if (s->variant->id =3D=3D Y700_OV13B10 && s->focus) {
> +		u16 dac =3D clamp_t(u16, s->focus->val, 0, 1023);
> +
> +		ret =3D y700_write_addr(s, GT9768_I2C_ADDR, 0x03, dac >> 8);
> +		if (ret)
> +			return ret;
> +		usleep_range(100, 150);
> +		ret =3D y700_write_addr(s, GT9768_I2C_ADDR, 0x04, dac & 0xff);
> +		if (ret)
> +			return ret;
> +		usleep_range(100, 150);
> +	}
> +
>  	return 0;
>  }

[Severity: High]
Can y700_apply_controls() program an uncommitted value from s->focus->val
and desynchronize V4L2 control state on a VCM write error?

In V4L2, ctrl->val is the temporary p_new staging slot rather than the
committed ctrl->cur.val.  A read-only VIDIOC_G_EXT_CTRLS query for MIN,
MAX, or DEF overwrites s->focus->val via min_to_user() without restoring
it, and VIDIOC_TRY_EXT_CTRLS leaves the tried value there as well.

Because y700_s_ctrl() ignores ctrl->id and y700_start_streaming() calls
y700_apply_controls() directly instead of __v4l2_ctrl_handler_setup(), any
later exposure/gain update or stream start drives the lens to that
uncommitted value while VIDIOC_G_CTRL still reports cur.val.

Additionally, if a GT9768 write fails during an exposure or gain
VIDIOC_S_CTRL, the OV13B10 registers have already changed, but
try_or_set_cluster() aborts before updating cur.val so later attempts to
restore the old value are skipped by cluster_changed().

Dispatching on ctrl->id in y700_s_ctrl() and calling
__v4l2_ctrl_handler_setup() in y700_start_streaming() avoids both issues.

[Severity: Medium]
Does running the GT9768 writes unconditionally in y700_apply_controls()
add unnecessary I2C traffic and sleep latency to every exposure and gain
update?

Because y700_s_ctrl() ignores ctrl->id, every per-frame V4L2_CID_EXPOSURE
or V4L2_CID_ANALOGUE_GAIN update on OV13B10 performs two redundant I2C
writes to 0x0c and sleeps 200-300 us under ctrl_handler._lock while
contending on the CCI adapter.  Conversely, each focus step rewrites all
five exposure and gain registers on the sensor.

[Severity: Low]
Could splitting the 10-bit DAC update across two separate I2C transfers
with a 100-150 us gap leave torn MSB/LSB state in the GT9768?

If the write to 0x04 fails, 0x03 already holds the new MSB while 0x04
keeps the old LSB, and crossing a 256-code boundary can drive an
intermediate code during the sleep if the DAC updates on 0x03.  The
Qualcomm CCI controller supports multi-byte writes, so sending
{ 0x03, dac >> 8, dac & 0xff } in one message (as dw9768_set_dac() does)
updates both bytes atomically.

[ ... ]

> @@ -549,7 +636,7 @@ static int y700_init_controls(struct y700_sensor *s)
> =20
>  	s->link_freq_menu[0] =3D s->mode->link_freq;
> =20
> -	v4l2_ctrl_handler_init(hdl, 4);
> +	v4l2_ctrl_handler_init(hdl, 5);

[Severity: High]
Is hdl->lock missing an assignment to &s->lock here, allowing
y700_start_streaming() and y700_s_ctrl() to race on the VCM and
s->focus->val?

struct y700_sensor comments that s->lock protects both the sensor state
and the V4L2 control handler, but v4l2_ctrl_handler_init() leaves
hdl->lock pointing to &hdl->_lock.  y700_set_stream() holds s->lock while
y700_s_ctrl() holds ctrl_handler._lock, so once
pm_runtime_resume_and_get() succeeds in y700_set_stream(), concurrent
focus ioctls run in parallel with y700_start_streaming():

CPU0                                CPU1
y700_set_stream(sd, 1)
  mutex_lock(&s->lock)
  pm_runtime_resume_and_get()
  y700_start_streaming()
    y700_vcm_init()
    y700_apply_controls()
      write 0x03 =3D 0x02
      usleep_range(100, 150)
                                    set_ctrl_lock()
                                      v4l2_ctrl_lock() /* hdl->_lock */
                                      y700_s_ctrl()
                                        pm_runtime_get_if_in_use() > 0
                                        y700_apply_controls()
                                          write 0x03 =3D 0x01
                                          usleep_range(100, 150)
                                          write 0x04 =3D 0xff
      write 0x04 =3D 0x00  <-- torn 0x0100 DAC value

Because the I2C adapter lock is released during usleep_range(), the two
contexts can interleave GT9768 init and DAC writes, leaving a torn 10-bit
DAC value or overwriting focus with 0x0000 from gt9768_init[].

This lockless read of s->focus->val can also observe a raw unvalidated
s32 written by user_to_new() in set_ctrl_lock() before validate_new()
runs, which clamp_t(u16, s->focus->val, 0, 1023) truncates (turning -1
into 1023).  In addition, y700_s_ctrl() can race with y700_set_stream(sd,
0) before pm_runtime_put() and issue I2C writes after streaming stops.

Setting hdl->lock =3D &s->lock in y700_init_controls() serializes both
paths under the same mutex.

[ ... ]

> @@ -574,6 +661,9 @@ static int y700_init_controls(struct y700_sensor *s)
>  		s->analog_gain =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
>  						   V4L2_CID_ANALOGUE_GAIN,
>  						   0x80, 0x7c0, 1, 0x3e0);
> +		s->focus =3D v4l2_ctrl_new_std(hdl, &y700_ctrl_ops,
> +					     V4L2_CID_FOCUS_ABSOLUTE,
> +					     0, 1023, 1, 0x200);
>  	}

[Severity: Medium]
Should the GT9768 VCM be exposed as a separate MEDIA_ENT_F_LENS subdevice
rather than adding V4L2_CID_FOCUS_ABSOLUTE to the sensor subdevice?

Standard userspace camera stacks such as libcamera discover focus
actuators via a linked MEDIA_ENT_F_LENS entity wired up through the
lens-focus Devicetree property in v4l2_async_register_subdev_sensor(),
not through focus controls on a MEDIA_ENT_F_CAM_SENSOR entity.  Mainline
already has drivers/media/i2c/dw9768.c for this VCM register layout, so a
dedicated lens driver also avoids duplicating VCM handling here.

[ ... ]

> @@ -657,6 +747,13 @@ static int y700_get_resources(struct y700_sensor *s)
>  	if (ret)
>  		return dev_err_probe(s->dev, ret, "failed to get regulators\n");
> =20
> +	if (s->variant->id =3D=3D Y700_OV13B10) {
> +		s->vaf =3D devm_regulator_get(s->dev, "vaf");
> +		if (IS_ERR(s->vaf))
> +			return dev_err_probe(s->dev, PTR_ERR(s->vaf),
> +					     "failed to get VAF regulator\n");
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Will requiring vaf-supply and running y700_vcm_init() unconditionally
break generic ovti,ov13b10 Devicetrees that lack a GT9768 or vaf-supply?

y700_of_match binds to the generic ovti,ov13b10 compatible string, which
has no documented vaf-supply property.  Although y700_power_on() and
y700_power_off() guard s->vaf with if (s->vaf), devm_regulator_get()
either fails probe with -ENODEV or returns a non-NULL dummy regulator.

When a dummy regulator is substituted, y700_start_streaming() then calls
y700_vcm_init() unconditionally and aborts streaming on the I2C NACK from
0x0c.  If VCM support stays in this driver, using
devm_regulator_get_optional() and gating y700_vcm_init() and
V4L2_CID_FOCUS_ABSOLUTE on VCM presence preserves compatibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179862046336.17944.=
16775023229569004881@163.com?part=3D2
