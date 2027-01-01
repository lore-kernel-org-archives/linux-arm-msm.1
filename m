Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766413;
	b=e0/f7gAqLPg6SkuqGgypWB414zcYf1SndPhwV0k777/Tvi4p5skKSiO0xk3YELK24E0Q
	 oZ9gQa7E4DwXFq1fxyZHVM1i43i+VlQLnFIiwGDFIvwfrZCC54qsztU1LWw4SjdALVKkH
	 1t6J7f/319TiomOxztqj5ucTvucQ3TnNYoILODIgiVfqKp9p8uCl0Ao8el7nppK4YlNFU
	 B38lhecV3ppeAhEOYnH299RKXZo5Y4V6wn5ExQvGVaqqGy3fP+73FrpPECRyVgbSHVzza
	 JAa7LtbMohsj1TYIJEj5DN9mMcI70ZYEMMtK069ykSCAtX55f9AC3L/YHtLBhl8n2aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2zXsLrSLl//VYP9hrzQTIBvsIi5UtvSXZ3lJBoANsJc=;
	b=PkLonl9SPMVRNdqv82/xrnNixWt05ZX/ngW4NotX7cswhWUGW0a8Wi2mT1xIoPLIEzrh
	 RanBBoqKDrKLJJZBE4OfcqR/Ax7SFvK28n2nH0F3xhjbcGUk05UqoMyfTA5a7FnQuhU9U
	 ZRE/Jc6o42VSVtPjL8tllkI0z04143Nw+XZI1R3vzbKh3obMGLCYExu4wpV1mza2afdDr
	 0BejnhU67s39O0SY7EtSaROeADanHhrA1cPfkjEhk0Vcx9zgShlFEEjeX6lHWry9eledm
	 wKDgeJ2y7m4bHgWKWn7vemxKn7CrCgHHNp62nkJ/ONJ6nY8Q9lYfHRW/IK55w5bBANg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKG3eiLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD157606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 01:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKG3eiLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47ECD1F000C4;
	Fri,  1 Jan 2027 01:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798766413;
	bh=2zXsLrSLl//VYP9hrzQTIBvsIi5UtvSXZ3lJBoANsJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fKG3eiLR/HmF37V2PpqUw4kXLqdCrAcRNtQyKDLQB7GaqCQBpaYR4o4JAcJky3pGS
	 KdwQyTW8juSgfFt/FDt8M5Svg/b7TD3eWs2Xs5cXWLU//ki5YpuhL9lUThT/3rPYvy
	 lgVgfdmXU+4qBEIlu/mAkpin0BFJlZLKwNbOGexcr8+Y+2t7mEngBsF6sv0r6cUUdj
	 dNM86zqhiHW/FwcLlO+dw09BXEhjrQwMfgUDn2EDKAdy+RLNc5aAjY2eGVt1jE8I1/
	 aVONwLXY7LejSN+EMORDdr/zX55J6AjTdXhTIvVocrnblS1GCW7I/Jt9vKRzSDdQ8l
	 gIOXM0VC1nKwg==
Message-ID: <sashiko-outbox-294433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] media: qcom: camss: add test pattern generators of
 QCM2290
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101-camss-tpg-1-0-v1-1-e953ae1c9fcb@oss.qualcomm.com>
References: <20270101-camss-tpg-1-0-v1-1-e953ae1c9fcb@oss.qualcomm.com>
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
Date: Fri, 01 Jan 2027 01:20:12 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: qcom: camss: tpg_stream_on() enables TPG when pattern
  is Disabled
- [Medium] media: qcom: camss: no exclusion between tpg and csiphy on
  top mux bit
- [Medium] media: qcom: camss: unlocked tpg->testgen.mode and tpg->fmt
  reads
- [Medium] media: qcom: camss: fixed 240 MHz TPG clock lowers shared
  CSIPHY clock
--

commit 03e9337605ca0dcdb6bc87b2b3840766ffe904c7
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

media: qcom: camss: add test pattern generators of QCM2290

This commit adds support for the v1.0 standalone test pattern generator
block and enables the two TPG instances on QCM2290, adding a spinlock to
serialize access to the top-level TPG mux register.

> diff --git a/drivers/media/platform/qcom/camss/camss-tpg-1-0.c b/drivers/=
media/platform/qcom/camss/camss-tpg-1-0.c
> new file mode 100644
> index 0000000000000..f4cf2179353db
> --- /dev/null
> +++ b/drivers/media/platform/qcom/camss/camss-tpg-1-0.c
> @@ -0,0 +1,212 @@

[ ... ]

> +static void tpg_set_mux(struct tpg_device *tpg, bool enable)
> +{
> +	struct camss *camss =3D tpg->camss;
> +	u32 val;
> +
> +	guard(spinlock)(&camss->top_lock);
> +
> +	val =3D readl(camss->top_base + CAMSS_TOP_TPG_MUX_SEL);
> +	if (enable)
> +		val |=3D BIT(tpg->id);
> +	else
> +		val &=3D ~BIT(tpg->id);
> +	writel(val, camss->top_base + CAMSS_TOP_TPG_MUX_SEL);
> +}

[Severity: Medium]
Can tpg_set_mux() hijack the PHY input of an active CSIPHY pipeline?

camss_link_entities() cross-links csiphy[0..1] and tpg[0..1] to both
csid[0..1].  Because CSID 340 only selects PHY_NUM_SEL, BIT(tpg->id) in
CAMSS_TOP_TPG_MUX_SEL switches that input globally for all CSIDs.

Neither link setup nor stream start excludes csiphy[i] and tpg[i] from
running together, so starting tpg0 on csid1 while csiphy0 is streaming to
csid0 flips BIT(0) and disrupts the active sensor stream.

> +
> +static int tpg_stream_on(struct tpg_device *tpg)
> +{
> +	const struct tpg_format_info *format;
> +	u8 payload_mode;
> +	u32 val;
> +
> +	format =3D tpg_get_fmt_entry(tpg->res->formats->formats,
> +				   tpg->res->formats->nformats,
> +				   tpg->fmt.code);
> +	if (IS_ERR(format))
> +		return PTR_ERR(format);
> +
> +	payload_mode =3D tpg->testgen.mode > TPG_PAYLOAD_MODE_DISABLED ?
> +		       tpg->testgen.mode - 1 : 0;

[ ... ]

> +	val =3D FIELD_PREP(TPG_DT_CFG_0_FRAME_HEIGHT, tpg->fmt.height) |
> +	      FIELD_PREP(TPG_DT_CFG_0_FRAME_WIDTH, tpg->fmt.width);
> +	writel(val, tpg->base + TPG_DT_0_CFG_0);
> +
> +	val =3D FIELD_PREP(TPG_DT_CFG_1_DATA_TYPE, format->data_type);
> +	writel(val, tpg->base + TPG_DT_0_CFG_1);
> +
> +	val =3D FIELD_PREP(TPG_DT_CFG_2_PAYLOAD_MODE, payload_mode) |
> +	      FIELD_PREP(TPG_DT_CFG_2_USER_PAYLOAD, TPG_USER_PAYLOAD_DEFAULT) |
> +	      FIELD_PREP(TPG_DT_CFG_2_ENCODE_FORMAT, format->encode_format);
> +	writel(val, tpg->base + TPG_DT_0_CFG_2);
> +
> +	writel(0, tpg->base + TPG_COLOR_BAR_CFG);
> +
> +	val =3D FIELD_PREP(TPG_COMMON_GEN_CFG_PIX_PATTERN, tpg_pix_pattern(tpg-=
>fmt.code));
> +	writel(val, tpg->base + TPG_COMMON_GEN_CFG);

[Severity: Medium]
Is it safe to read tpg->testgen.mode and tpg->fmt here without locking?

tpg_set_stream() drops tpg->ctrls.lock after v4l2_ctrl_handler_setup()
before calling configure_stream(), while VIDIOC_S_CTRL updates
tpg->testgen.mode under tpg->ctrls.lock in tpg_configure_testgen_pattern().
Reading tpg->testgen.mode twice can underflow payload_mode:

CPU0                              CPU1
VIDIOC_STREAMON                   VIDIOC_S_CTRL (V4L2_CID_TEST_PATTERN=3D0)
  tpg_set_stream()
    v4l2_ctrl_handler_setup()
    tpg_stream_on()
      tpg->testgen.mode > 0
                                    tpg_configure_testgen_pattern(0)
                                      tpg->testgen.mode =3D 0
      tpg->testgen.mode - 1         <-- underflows to 0xff (mode 0xf)

That writes reserved payload mode 0xf into TPG_DT_0_CFG_2.

Similarly, tpg_set_format() updates tpg->fmt unlocked because active state
is not initialized with v4l2_subdev_init_finalize().  A concurrent
VIDIOC_SUBDEV_S_FMT can race with the multiple tpg->fmt reads here and
program mismatched format, dimensions, and pixel pattern.

> +
> +	tpg_set_mux(tpg, true);
> +
> +	val =3D TPG_CTRL_TEST_EN | TPG_CTRL_FS_PKT_EN | TPG_CTRL_FE_PKT_EN |
> +	      FIELD_PREP(TPG_CTRL_NUM_ACTIVE_LANES, tpg->res->lane_cnt - 1);
> +	writel(val, tpg->base + TPG_CTRL);

[Severity: Medium]
Should tpg_stream_on() assert the TPG mux and enable TPG_CTRL_TEST_EN when
tpg->testgen.mode is TPG_PAYLOAD_MODE_DISABLED?

V4L2_CID_TEST_PATTERN defaults to 0 (Disabled).  On newer CSIDs (680, 1080,
gen3), __csid_configure_rx() only enables the TPG mux when testgen.mode is
not TPG_PAYLOAD_MODE_DISABLED, whereas CSID 340 does not check testgen.mode
at all.

Mapping TPG_PAYLOAD_MODE_DISABLED to payload_mode 0 and unconditionally
enabling the mux and TPG_CTRL_TEST_EN causes a Disabled TPG to override the
mux and stream an Incrementing pattern instead.

[ ... ]

> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada15a0..1dd8ee929527c 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -951,6 +951,36 @@ static const struct camss_subdev_resources csiphy_re=
s_2290[] =3D {
>  	}
>  };
> =20
> +static const struct camss_subdev_resources tpg_res_2290[] =3D {
> +	/* TPG0 */
> +	{
> +		.regulators =3D {},
> +		.clock =3D { "vfe0_cphy_rx", "csiphy0" },
> +		.clock_rate =3D { { 0 },
> +				{ 240000000 } },
> +		.reg =3D { "csitpg0" },
> +		.tpg =3D {
> +			.lane_cnt =3D 1,
> +			.formats =3D &tpg_formats_gen1,
> +			.hw_ops =3D &tpg_ops_1_0
> +		}
> +	},
> +
> +	/* TPG1 */
> +	{
> +		.regulators =3D {},
> +		.clock =3D { "vfe1_cphy_rx", "csiphy1" },
> +		.clock_rate =3D { { 0 },
> +				{ 240000000 } },
> +		.reg =3D { "csitpg1" },
> +		.tpg =3D {
> +			.lane_cnt =3D 1,
> +			.formats =3D &tpg_formats_gen1,
> +			.hw_ops =3D &tpg_ops_1_0
> +		}
> +	},
> +};

[Severity: Medium]
Will a fixed 240 MHz rate for csiphy0/csiphy1 underclock an active sensor
stream on the sibling CSIPHY?

On QCM2290, csiphy0 and csiphy1 share gcc_camss_tfe_cphy_rx_clk_src with
CLK_SET_RATE_PARENT, and csiphy_res_2290 runs them up to 384 MHz.  Powering
on TPG0 calls clk_set_rate() with 240 MHz in tpg_set_clock_rates(), lowering
the shared clock under an active csiphy1 stream even after TPG0 powers off.

Requesting a minimum floor with clk_set_rate_range() and releasing it with
clk_drop_range(), as VFE does, would avoid lowering the shared clock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-camss-tpg-=
1-0-v1-1-e953ae1c9fcb@oss.qualcomm.com?part=3D1
