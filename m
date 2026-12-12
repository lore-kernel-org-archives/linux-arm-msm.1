Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117467;
	b=4GZ00nTm4XdFzlLYr0oArrhJciXz5jEaRMoYw1t11XqABu8c5sSmSHyAFnm2bdjhtaHh
	 l54fkUn75YPTNJwIbQPImp7yfKSFdQ8PkRMNWmlbJuHCUZd6ofdjLoEgSjdM75R28SnGP
	 QerQuYQVVzeoBoHQd/MFyx5v17euBFR4I+ybt1O68NasPj/UhpqBCqMNlOxo07/9oqLG8
	 XLP26c4KemfZuT/EfQr6or0Mfv19M0ZKXqp8e73Fknn7OnNQh/Ge0qP0nxcZKU9yNik9o
	 ssSLRnEHXLInVUVC68ikhydcY6T4CGgJYvF1Rau7CBe23apT5dwA8+mddZTvieXb2CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117467;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
	b=MGASaDaA+oBZ8lxwlRdDYRhOXhmKzFSuY3xI10dLDfxDcy22DyH42wTI2HdJYwhVR5aX
	 UkCMYaUwMXO1faDEaq22v+fY00PQlfyLtvbkn901tFJi0WjK7MzPd7dmcFF0yla/YZ7i/
	 E7qhqHvBalXLCqkX93azpAoR91S9v9MjP4CLD9W9QsFcBGan2Hhp0Cjz2VtVsywaFxtLG
	 dKNXiHGf2SZIcaJAvR95+dyH4d/0dBmZ3LXT4NE2RyWRJE70wJFeFR5SKrX+jihWrHluU
	 EvWdAmdEHtuID9lD4BbWpBUVleihbRxYC2vCeb/udgxBnYInOkoDRJXrwM8b022uM2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkpVPlvG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kInpTjaO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117CF606A338
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117CF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkpVPlvG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kInpTjaO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaoGh072468
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=; b=OkpVPlvGA1f0zkRV
	REDJzhYdkmbvoPQmlB9/8z/ESrTo0cl3OUYkw6l+f21NPoz/IHShPAzkkrs+yLV4
	q3rIo9hqEdRUhuNC7Q05CTLADymdP5zxaKGK78X83XeaKrOAjE9UcZ7rbQQjf0Ak
	yshw+ML1dU9Ylc51wZaMxf0CHEpAFoyBDC58UslzoxU9PEiUAwXTLh9Ck7bGHpkd
	eAOHYlfxlTZq1iiAtcuR18ZiHBQ+/CzBC8QYSWcbG5UtNmqJ18CcH95gzJ1hPE1l
	1db3maV+y5obhTGJTKCcKk6e3IBgBQ0Y9subgWgKlxR5XP7hH2UbRbLQix+iaJmB
	M+Dzqw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksm13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55b9c13273dso36858081cf.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117465; x=1797722265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
        b=kInpTjaO3Dt3MZw5boE+Tfb25HRAUFOh9qVgrwmNfEW5ZmsYob6IoU11DVHoEDt6Hc
         2DeiosWC+9HEld+ROL66ZewndzB8jOICY1PkPhClZprUTENcIwwlCF9tCyuh4tlMaxkY
         253Ly1+UKPFuP0Gd+y6C+rVtq5uaeadIh5Xo+jKFu1ce7TzVCtdFEEQomuakR1fkm+xq
         24loUpQM0Y0pBVf509PNOYdJEEAE+tB0yYiXbW0T71HNeSZyLcSTvq4MWtR1XUflYhFA
         r1vpP9a0UoqiinccH9Y0igW0KEBqBvvRhodMKHP+f3dqKakqJ0ZqfOIw9a3h6NkBI05d
         u/vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117465; x=1797722265;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
        b=lwuBOOlIZEVFQept2OmVzbXYyJvaqEnEO7OLDEIKx5EUqDsK/mblqnyS3Pk3Pazurq
         RX/d5wEbPU4olkFy0zMa8d5OFiK1w4NasPvJZ7VMs3NzzufXU4hArQuD1D0ZJMiBFG8y
         uFbrnpDo5uZVpZR6wAkJX7eNmJyg8jRhgOVCElItbsN3dovc8RrmL2M5QE2EJxFKaUhF
         O6MeScKnWjCPsQWGtzsSHQR64H4BsmVhYCwvIm4skv4ciX7QNz9coXZg3PRftcnluqna
         QjUHoklI+MW9Kacu0Ijqwxr8kuMPtXkrikgB96wyxzRmwuh+AOwj56BvJByfXNn+j7if
         GdDw==
X-Gm-Message-State: APuU4Z/gF6HhG66rsqrrTXjs0R0a8uNHjhcf2Tz0Gmxe10Ef5dU2n7FR
	II4z+LNJwPdenjyx7Sr9VNy7gjG6o4PJElsyHr4Ulqv9N5slHAooEKMCxdqnN3ZIYBdVGgoP/P3
	CUmGrtIE6B0KV5FSda8eMcYxC7x4GYRotdEdEqK5FEinArTzgYpEDLUfPWRBQ9yaakZNG
X-Gm-Gg: AZFdTZd2TL9b7ShC4ZMOz+ztnAgzqFBN4dCNL3pq81Nhe0gbCxX34TwTftdBx+MAjgN
	kW2rELGIwBEF5GDUX0VFCs8Ot7TC821zOyJuFRv8fvn7DY+95w3Ey3Dttth4Qmt6o8PqVPaPDym
	29sMhQAgv2iNvtmUZ5yGXHJVSKDXonnxGswzovxQ998Wqegq+FqPPQRwWUhLGJhyMaGfqRbkvKR
	FHESIA3BxD/Hxvfis8QfhYzgfbAg3u8i+1AkcDL1ix2gVr/fBhuOhqEZNextwHVMBHId7Usl5GK
	hFOv4m6OzTd+Z4MBS/xIopbrXLnS/j0OI4LWrFuFdT7JkXqGefLY3VG+HkFHX7WMTXWq1+H0odR
	ngnBJR0rdcDb06zVo8Sx3rVaI4XYcFYodckX9LhuEhSdCTSelXB6juoFIjrBTQDrIPCwZ5A9Ojk
	nL6kNaJA7+cSE0BmsCRR/wox1R81DmZSc8lhy4kqZeS5l3ujRW5zfyKL7W/Pb+eA==
X-Received: by 2002:ac8:5a06:0:b0:55e:19:4bf5 with SMTP id d75a77b69052e-55ea9d9aac1mr42906741cf.36.1797117465480;
        Sat, 12 Dec 2026 15:17:45 -0800 (PST)
X-Received: by 2002:ac8:5a06:0:b0:55e:19:4bf5 with SMTP id d75a77b69052e-55ea9d9aac1mr42906211cf.36.1797117464886;
        Sat, 12 Dec 2026 15:17:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Bryan O'Donoghue <bod@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Jordan Crouse <jordan@cosmicpenguin.net>, linux-media@vger.kernel.org,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Robert Mader <robert.mader@collabora.com>,
        Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 0/8] drm/msm, media: define the UBWC buffer layout
Date: Sun, 13 Dec 2026 01:17:28 +0200
Message-ID: <179711279295.3092400.3943311834762110019.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwcztXDwcPBkr
 8zA650v0ziJORGJPqFSnAQ8YEKsNxm7qa0MjGPPq7j97XKoM9ZRnMpC3RkW1S5g8PLbHBnF6WQN
 3V44oOAfvy630ySb++fJ0fwmOWTRCvA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/iS+NszxcD4s
 brpWp0kbi6u1u8CzmG58yZjnGNFDqtwBpYmPkkH46X9q2zokB0I4cvh8lFDsHp56SSo5tWmtSv2
 GaN5Aogny88ybbXD1cWmUSMpRPJ6s9D67mwJEAHitF5laRCUNJvpoXQZOyTfMbuRzx/OdTcNMjh
 NGHRvknVNuirYaWAypk6Lv1gLbdWk6WzcFfC7Qqbz78EPJjMpWO+GE1lB0z6aUAmfjVoopixVoX
 GtpAZ1Tcj49kTOr39sxhqKQJLXsW/B8Y/0uSc1dswVCogVOpHE2TnvFU87uxP3CM4bF8MDLcsZT
 CIYVZTohQ15ika4asvCz1oXrTue1eYcshHU5+aG5pjZou9EC9IIWv0JSRAqEP7Z4PCEzyndqpjt
 bhVCmtgwqgpR9d2H0Gs99U9tTtsiXkblhEFG0eF8WHjI9jm9eenYX0+fkAKe6faZeDvTib29Zrk
 U6KC3nNUoc474Plkanw==
X-Proofpoint-GUID: pT3n-wUi276FUh4dRe1FXB8ONbjbyfiC
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1dd61a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=e5mUnYsNAAAA:8
 a=VhSX9JCd_iNTrYLwdgYA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: pT3n-wUi276FUh4dRe1FXB8ONbjbyfiC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 06 Nov 2026 15:44:06 +0200, Dmitry Baryshkov wrote:
> The layout of UBWC buffers (DRM_FORMAT_MOD_QCOM_COMPRESSED, V4L2 QC08C
> and QC10C) has never been written down. The V4L2 formats are documented
> as opaque with four or eight planes, the DRM modifier as "macrotiles".
> In practice the video decoders, the GPU and the display controller
> exchange these buffers, so each side has to reverse-engineer the layout
> from the other drivers. Nicolas Dufresne asked for a contract to know
> what the V4L2 plugins have to compute when passing decoded frames to
> DRM.
> 
> [...]

Applied to msm-next, thanks!

[1/8] drm/msm/dpu: fix the comment on the RGB UBWC plane count
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2dd9576944f2
[2/8] drm/msm: separate compressed P010 and P030 (TP10)
      https://gitlab.freedesktop.org/lumag/msm/-/commit/b8b306228301
[3/8] drm/msm: move the UBWC plane size calculation out of DPU
      https://gitlab.freedesktop.org/lumag/msm/-/commit/73cd3af2422d
[4/8] drm/msm: check UBWC framebuffers against their layout
      https://gitlab.freedesktop.org/lumag/msm/-/commit/5bdd4ddf7565

Best regards,
-- 
With best wishes
Dmitry


