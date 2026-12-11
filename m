Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014270;
	b=JKwIU1FZsPYrLuVMbTLZVjOJ0s5xLJEY4ttnZfxiZMiAtdBTdWIIKxhzzglS0gGd8RbM
	 v6L08DqFmaC7GaJd70gwjwiROR9oPftA4MmNtUHhFrhn4rsP1i1dL/48kM4WkvpX1f9OD
	 Bw8U9f4w8mEmDbjj8SU0XxTTbYkEJd9ZKMNTZ5CYQ6KbjnRlCiPUzdaaO8s/3Xxn/kFtk
	 ZBO5oBXQcWsOcjbAziKvT2c87Haxsafi2kQPKcV0akoq2dBS+eQCCctG57uPZPlDvub4b
	 d6puj77iFn+HxpGNDpG9hzMvMroPinNE3ek9/HF1j1AtkEjfa+rzI22oWDD1luypcMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
	b=nZYCoQWvqIu/MqeGPtDPIhrLY/+cjh9CqA0fEYt/3VxREbHSrvNdL3e5J4NRCre2E3ct
	 BYdtm0yETELQKa7D3RuFUo9j0iGyRJne0YU+vSLbZaMJPRakGF87mMtkbpsJ+MNxUOQfh
	 cpeIsekQXBStk2Whxrb8Wpod8XVJAP9iDTQaebdjdO0pDIL854c4AF9WxJwXcBiYS8JDL
	 Hb6MkJWPKXDd1cM9G+mss/aEKVTh1RjML5Vl83hturB1FND4sqUz7z1pRlX6krfC95ImU
	 QKEarDcpfUHkyg64uPpDk4lW8Td8sCDB4CWoArRz+U0/2PecoMpOGapyTKp0gS+6Q/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfKn66Uh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQHxgr80;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81563606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81563606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KfKn66Uh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQHxgr80
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuc1I1173499
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 18:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=; b=KfKn66Uh1SbGpoAQ
	hr7LaqhWPdUEe+jpaG0KNr/kXEo1SqRB4oJa7QSsVrUUDYk88utnvtBU2k6XJBXh
	52Xy06mq3Dvjh0gP8RKunV9atwv8Zpz4lCwmcgD7B7DamRbwrhp+y6dIu7YhBA34
	Pfuyo0M9L4CfTh8oLtY9w50F39/AiyuB7QHxWvooULo87SaMCg7IbcQ5U3bo354W
	9Mmuo0jY32KMUWF8PZGHggyxtDFegi8NBV9VT5oM/rwnKla/kr8dQLlALG2PpxoT
	pccvXL8lmc9IqTvkMhQxPmgkSk9HN8f0nxSh+1YwggV4Afl129NU95O8IgaCLret
	MyHsCA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt92smf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 18:37:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55b9c13273dso18185891cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797014267; x=1797619067; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
        b=BQHxgr80Gg4rLc/Vb7VVoDPieJRAfb8ucwiIobH/scPKPLK+8kBlzPLmxehwPBDQVD
         9KCTlzF03tisfHGO0qg4B/L1ltFnyaZ4dV94IFEiTTDrQeSi6r5/8PX2k9lEPa/nANpV
         u6QZ99N22rwJq5PpEFbgQtvaP7X6pJijMMVbxfECjWZEzMjcAj3LeT0y0rURSfcAMRQc
         xh2tTyJeUL8/g4YmunSMiq1cBGVy6RxAfkvBOgYRjZV4HevNaRLqVeeTMrWzeg8FMYhs
         9E6xdBlUq27U0HLdoPxUEpNOfdGApaIGYqviuDg2lrDNX4DZY3t3GeDL6Nans3ZaoNE7
         RklA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014267; x=1797619067;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=He9v0ddyuTxrmnMR5oNf7DDwOnjmUnGMuh8Kd+n5sNI=;
        b=q90TRYDkE1GSIKU7+djisDkmqVCuEYYFe/JXvTs4JlXJGPBolxoE+ESCTztFwFrIbn
         zFTXGdxb7mgedxCCtP99G+76qeTYxTSNV+Hh1NVB9VDcWj5pfOWgUcUlun/QMcXV/QdW
         W7ZKBn8wtyu1rKjT1XPp2OqXg6rpa9F2S56DEkWlvXf3P0ecZqSn6TKv8j6Rt5xtoI7d
         oEkK1xncnoZiRcSF8e1vZws+uO415RF7bcrCKlKt4lZ1F/E4816DQeyy7g1eTrWVgaTd
         L/aGMr96sm6jwA6kcEZRcbYZyqap4ILSqIDRBLh5jE8UU+4Ma4bsr2ipm5q/Uszi010e
         0s4A==
X-Forwarded-Encrypted: i=1; AL+hErGAtZlkZDOn+s5JUuPo2oy5DbETkdlAZKiuz4nXNyBlTt1LOIKwORHsTS1oPD9YpIeCcz9luzR4t+WBQE1e@vger.kernel.org
X-Gm-Message-State: APuU4Z/7ttze5XmHLbmSfJS+Xr9XoQXMjy2sEISFKf6S8d5YUVZFwe0m
	vobICfRM7H2bkDCa/hN0ShX5PUgTbZs338XPVq3aMSh/GbD+rccowi8hAMa9X64LxnkMnAbcacT
	m3riL4jA/exGBjXeYzv1kpft55OR9WaICRKYZBR37/EK79RZrSGP6UoUEMwMt10zX2zBE
X-Gm-Gg: AZFdTZcY6vBDFBUvfXxYsG/qZPO8zU4m8nMyE9TwtpYhp6nOaYTcOqwvyWcIpVG5sX6
	Ak9H7+8l1ETKw5kWRA9XoFcwptnPGszCCw/EMsl9CcjlzmCAVvxEtF/FO94umu2DHvr2bhMJCPa
	vSNk1K8fcdl4iXP9VuNqPHdbBuXVkYJfvl06I3lYLQRcflYEs6xGxY2e+7esCujlHDEu37lIjCw
	ZAlSLMQ3NtjkDTdwXxmpx5mnx3p94jd0rp1mbI0wf8KnJEjq6ZROufd3v/5mF4TRQSbwphF97xs
	28+Ya1VdGEDJlUHSx+vOqJf9mYe8f2GJfHM6cidF514x8HF4oMpdIvZLbi2X2VRjpr0BMx6EeLi
	trmFlLcKo0Hr0o7IKI2bdvEjnvpSBBvAQ6ZzNjP0NMOr8kwcdnXCwpUURoe9NiakdeIMk/15tNY
	5vZb03w2Edk+BCPD3s/Q3ieq8FnsDxOZcF4U1EHqHCYTk3V4dU78e+vApcfhY4/A==
X-Received: by 2002:a05:622a:34b:b0:55a:5056:d3b9 with SMTP id d75a77b69052e-55e990ee911mr63622861cf.19.1797014266565;
        Fri, 11 Dec 2026 10:37:46 -0800 (PST)
X-Received: by 2002:a05:622a:34b:b0:55a:5056:d3b9 with SMTP id d75a77b69052e-55e990ee911mr63622261cf.19.1797014265897;
        Fri, 11 Dec 2026 10:37:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a67e41sm671539e87.83.2026.12.11.10.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:43 -0800 (PST)
Date: Fri, 11 Dec 2026 20:37:41 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <rob.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Bryan O'Donoghue <bod@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, Jordan Crouse <jordan@cosmicpenguin.net>,
        linux-media@vger.kernel.org,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Robert Mader <robert.mader@collabora.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Tupili Krishna Gowtham Reddy <tupilikr@qti.qualcomm.com>
Subject: Re: [PATCH v2 5/8] drm/fourcc: describe the Qualcomm UBWC layout
Message-ID: <rs5t437t347kz4adrmcy5wiogldszqyc2gmj75gevwtlpwoks7@37oetntws7dp>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
 <20261106-ubwc-format-docs-v2-5-82949f88f030@oss.qualcomm.com>
 <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfXwHpxFQ+2e6rR
 OgmQQvq9tJvFqFaHhgbxevT3N/AuOOAuRD0rO83+pJT+r3HcldOAw+LkPXFHNwoa+F6Z8fyO6r0
 Qz6MthJ+6532N1iLu4bSlwP5wsryOk0=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c42fc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=nrNJsVwv3dqPWtM2-JcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: x4U1EXMm8kO1nJrm4F4vTgQS-LHA-yqR
X-Proofpoint-ORIG-GUID: x4U1EXMm8kO1nJrm4F4vTgQS-LHA-yqR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX1qKoxq4SdqoI
 bS9ev3aMGPOJA7uyJ+fzGIVio4G9aSbLlElx4c75BIufyTkzSs8GupPTagIAck25y8nWTbV1/WE
 uumpU2Y2tNOiSEmk/naDIOLF8RLmApY42SmZXman9QnvbGkQiQ0yHleUN3q90wjiFEtF+uwjRhJ
 g6UOGb/d4ccYgX+GYAn3ISrp3ItVMKfHG2VyTm8PUxHWIwW5Bq7ugOJdf/bO/uS6nw1rU1Ccbsm
 dTGOzWcN8oNK0zmH/yfZghR8BzZlgEjV1ZrUPhaGkb7UkKLR4892cNorsMbVy+FEBSOLCqQHZXM
 idivhWKbam3ohMNQMz5Z9MMnegd1p9ALxz6Ft2od3ySudmzC6gI3P2qQ3KqDQVr8I27c3peaTZH
 7AALbKCI1toO5kxUrJ2PUApbnjegTLTvWkDDcU6dHlca1NIELLpWAqoe81AkxV/JBj/Zww+nY0F
 axGxEi+OmSTYOPYawIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110074

On Fri, Dec 11, 2026 at 10:05:18AM -0800, Rob Clark wrote:
> On Fri, Nov 6, 2026 at 5:44 AM Dmitry Baryshkov
> <dmitry.baryshkov@oss.qualcomm.com> wrote:
> >
> > The DRM_FORMAT_MOD_QCOM_COMPRESSED description talks about macrotiles
> > but does not say where the metadata is, what the pitch refers to or how
> > large the planes are. The msm driver derives all of that from the width
> > and the height, and the GPU drivers and video decoders allocate buffers
> > to match, so the layout is uAPI whether it is written down or not.
> >
> > Document it for the formats the display controller supports: the
> > metadata before the data in each plane, the tile sizes and alignments,
> > and the CbCr plane following the Y plane in the first buffer. The
> > display controller has always fetched it from there, ignoring
> > offsets[1] and pitches[1], and existing userspace depends on it: turnip
> > reports offset 0 for both planes. V4L2_PIX_FMT_QC08C and
> > V4L2_PIX_FMT_QC10C are the same layouts for NV12 and P030.
> >
> > The layout is stricter than the display controller or the camera need,
> > as they can address the metadata and the data of each plane separately,
> > but other users depend on it. The video firmware takes a single address
> > per frame and places all four sections itself, and the Adreno texture
> > descriptor for multi-planar YUV has only one address per plane, finding
> > the data after the metadata. Buffers shared with these devices have
> > to follow it.
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  include/uapi/drm/drm_fourcc.h | 64 ++++++++++++++++++++++++++++++++++++++-----
> >  1 file changed, 57 insertions(+), 7 deletions(-)
> >
> > diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fourcc.h
> > index 0bb049f91524..2c9f56df64c0 100644
> > --- a/include/uapi/drm/drm_fourcc.h
> > +++ b/include/uapi/drm/drm_fourcc.h
> > @@ -820,13 +820,63 @@ extern "C" {
> >  /*
> >   * Qualcomm Compressed Format
> >   *
> > - * Refers to a compressed variant of the base format that is compressed.
> > - * Implementation may be platform and base-format specific.
> > - *
> > - * Each macrotile consists of m x n (mostly 4 x 4) tiles.
> > - * Pixel data pitch/stride is aligned with macrotile width.
> > - * Pixel data height is aligned with macrotile height.
> > - * Entire pixel data buffer is aligned with 4k(bytes).
> > + * Universal Bandwidth Compression (UBWC), a lossless compression used by the
> > + * GPU, display controller, video accelerators and camera. The compressed
> > + * contents depend on the UBWC version and memory configuration of the
> > + * platform and are only meant to be accessed by the hardware. The layout of
> > + * the buffer depends only on the format and the size.
> > + *
> > + * Each plane consists of a metadata section followed by a data section, and
> > + * the planes follow each other, all in the buffer referenced by handles[0],
> > + * starting at offsets[0]. Each section starts on a 4096-byte boundary and its
> > + * size is rounded up to a multiple of 4096 bytes. The metadata holds one byte
> > + * for each tile of the data. pitches[0] is the stride of the first plane's
> > + * data and must match the value below; all other strides and offsets are
> > + * computed from the width and height of the framebuffer.
> > + *
> > + * For a width x height framebuffer, with subsampled planes being
> > + * DIV_ROUND_UP(width, 2) x DIV_ROUND_UP(height, 2) samples:
> > + *
> > + * RGB formats with 2 or 4 bytes per pixel (cpp), one plane:
> > + *   data: pitch ALIGN(width * cpp, 256), ALIGN(height, 16) lines
> > + *   metadata: 16x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *
> > + * DRM_FORMAT_NV12, two planes, Y then CbCr (V4L2_PIX_FMT_QC08C):
> > + *   Y data: pitch ALIGN(width, 128), ALIGN(height, 32) lines
> > + *   Y metadata: 32x8 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 8), 16) lines
> > + *   CbCr data: pitch ALIGN(width, 128),
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 32) lines
> > + *   CbCr metadata: 16x8 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 8), 16) lines
> > + *
> > + * DRM_FORMAT_P010, two planes, Y then CbCr, 16 bits per sample:
> > + *   Y data: pitch ALIGN(width * 2, 256), ALIGN(height, 16) lines
> > + *   Y metadata: 32x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *   CbCr data: pitch ALIGN(width * 2, 256),
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > + *   CbCr metadata: 16x4 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > + *
> > + * DRM_FORMAT_P030, two planes, Y then CbCr (V4L2_PIX_FMT_QC10C):
> > + *   Y data: pitch DIV_ROUND_UP(width, 192) * 256, ALIGN(height, 16) lines
> > + *   Y metadata: 48x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 48), 64),
> > + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> > + *   CbCr data: pitch DIV_ROUND_UP(width, 192) * 256,
> > + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> > + *   CbCr metadata: 24x4 sample tiles,
> > + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 24), 64),
> > + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> > + *
> > + * Two-plane images are allocated as a single buffer holding both planes,
> > + * with the CbCr metadata following the Y data, so the CbCr plane starts at
> > + * offsets[0] + Y metadata size + Y data size. handles[1] must refer to the
> > + * same buffer as handles[0]; offsets[1] and pitches[1] are ignored, userspace
> > + * should set them to the CbCr plane offset and the CbCr data stride.
> 
> On the GPU side we have one pointer per plane (so two pointers for
> semi-planar, three for planar), but each pointer points to UBWC meta
> data, followed by color data at an offset as described above.  So
> maybe for the last para, wording like:
> 
> "For example, semi-planar images are allocated as a single buffer per
> logical plane, with each buffer containing both metadata and pixel
> data for that plane.

As I wrote, this would break Venus/Iris. There the firmware expects a
single address for the whole image.

> The pitches[n] is the pitch of the pixel data
> for that plane, with the size and pitch of the metadata derived from
> that.  For fully-planar (3 plane) images, the Cb and Cr planes must
> have the same pitch."

The patch doesn't document 3-plane formats, but I can add it.

> 
> BR,
> -R
> 
> >   */
> >  #define DRM_FORMAT_MOD_QCOM_COMPRESSED fourcc_mod_code(QCOM, 1)
> >
> >
> > --
> > 2.47.3
> >

-- 
With best wishes
Dmitry
