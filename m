Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796237022;
	b=QaT3ZIxTy3MF7QWX2ov0QuYZl0fI8RfczboEQo3GGkF1Xt487L9d/4cL50Mx0vth/Uib
	 Pw48rOA4ptFRxQZ2evFRpJOZ+T/p/zj/zLyn9h06atGUSm7Kv2BLrDRPPP/fVJbapX9vY
	 0H8xWhGKu8u04sTK1aCtWnE1rNsi1PVTQhQuxvdnloeDMGflsj/AnqrYNPqCKP457Z8NL
	 NyQJc1aoulM0yr9JFT6q5y0seAnwJN9GLSsfS2st/98n9dXFZcW9LDsIkogBfxqbD75Er
	 nAc0Db9eK+MB123VZji3jhmuncZfeaHsR3yq+GRIxLKacTLw013FGMx6TJhq8M53PGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237022;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
	b=uQ1DOPtuYWx36CmYV4SHkX/K3PxCzjWrGIXBqMQgGpoObsF7X13JTKhvE4MjwRyFR99L
	 aX3HXf3I+iHD9UNst0Nm5lf+zv+T22SVG9G58ZSlebu/2FlBEUZNjQGCgGvB5ZDvOzlth
	 aWzmb8k3k7X+FasKIsvbALWCxXTHQ7A5ZEOIfFtcCwayHKjktBWgpQ0SxittUN6AAUcsN
	 PjjmUXZW1OtRyBwiyWuqS+mc3gx5jhaOq0KRqvPunZe5/zztE4rJ/kmbdke3eRNjSD6gn
	 a5ecfa6dl8o/nWofdWcvJU/A/f3WCc+/wHEpu2Q5wEXaB30ET8Zo0CHcGqsOJqT2K4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4Q8qxNI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bLufUhJC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9CB606A6BC
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 18:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE9CB606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4Q8qxNI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bLufUhJC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I6KkA1016943
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 18:43:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=; b=i4
	Q8qxNIMcpWnqCf6bYGNILezV8WAj9w41Vspi0fOdnYJyFL9e33Ba3Ig6Fm0ypaVB
	F2OVnQCMAqo065pCPkJEkdSl2IloNlUI9AL8CrZ/2nVGKTfzmrBXrwTJdSaka3Ge
	+9nHGrCeVP9RuQ1srCxqqPsKTQ05W8J0nk/Qa9O7ZD5Q4aM1rmO4rl/J0a8zJbu6
	srOTRL6o0BCEAB3RhZEbruO+JyNHIHuvCw9Uo8WAY/WFVAP+NnKd9hGfI+xuWqv0
	AwcHdw6R7Y34nwSMrJZzCv83d/dgc3Ff6yOnGDVMkFejx7wu2JyMqEwqAGhVUgu+
	jWeWTeqgVwBWZ8p0dyog==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamyp94yd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 18:43:36 +0000 (GMT)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-703a37d970eso14986816eaf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:43:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796237016; cv=none;
        d=google.com; s=arc-20260327;
        b=dM50R2juUOQyu3cAub6TXpiO+m5vRse4ZYuSsuzBACz2fjYrR6Wr/Xp6YR8lkPyN6F
         ROa71frWue5mIBkj27sx/gtOuJ8LAanHlCRjptCrLAf3hilBhCVXcnSYovtk8WrRc82V
         GnzuxGIZa2szOwHCpf91jNZCwfZyWQeBE+FK0a8x2nsUeflw5x68Ctcg5DaxPhpXycFa
         2M9BUeieN2/wrbAWNN3xRLd7Igb00QjRuw5sa6/zNzePckqgyBuWCqGW4pt5CBQThdVF
         rUcqLT9TQAQLCebSn/bG/wqMSUWchQWFq948JQrrC5GbKFBzxmGAdR018OYOaf+gs8de
         vhTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
        fh=CEKgfmPzxPplSxOYQLR3dASw2pOs92cB03d3+1LmM1w=;
        b=Ay2fy2g6HeTzXu1gGXrV6m3/UZbOciO41ozgqPhyIdzHmuxqs9MOIUMO7wr9CBusgb
         RQZ7lyjNULs8hvSss1/EqUuqHcICVZBqFFz5qpONkT5+kpbfUfDYeVOUCatqRTdUFEyF
         meU+N9qHnKyt8BxVdwlaGZbCLG2Hs0BNDt5f1cPF1pL7UjXICO8Sbth12MUQfNmlYKDn
         Zk8gMQ2sPC4SvVZWa8nhqn33T3teWQ6t3JIK5l4mlMLGQgLJqd3n05YVWYFeBKRbD55o
         3UJZzqUO4BBh5b0csdGbMKXcTVsQmsC3h20tX8euJ2e8bgLq980VgFRtplzP36+Yxmmp
         NOfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796237016; x=1796841816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
        b=bLufUhJCIjl29QqoYTwk80RKGGCvu6F5AW0kgODDlzfgySzcP1SahmrDyP/JC3xO/u
         CGDQ1g6OCUX6A8nKbN2GxInQwyJTkW2sJUF4h7Vf974zCWDZ7mMXeCtk5dvJEIs8DWIU
         BKq6wHGqel4T6nGUmwNt46t/24Dunt3YNRA/GZ+aQWfnnpVOflxMDyliIbyOdbYz48Aq
         NELl9RUVQpPbot1c8oO67w5Ps2NJRwCIiI2pryND5CwtMk8ZKlsUuLpc4eSlrxZrk40V
         APFMZRE455OM3cJ1EADocc20uKyIQtXdCDcN0ot/qXN7c2vOwrcgURh4VKHteYNq8L8t
         6oCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237016; x=1796841816;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yrdINFduZKqnEdBlGR1z9JyUxxIfRFRKqILZvSl2Jfo=;
        b=z5Y8QmHB4mpKThHQnAI/dNHN02/MKOqXowysEvhhh/yIfHBto4hFUO/VfG0Ugfb+oH
         RsJMPJhGw+PfAlObsKx+VjRMmyzL4QSnAFcgd+Slt7giRyrQOh2vpkaJL8iJnnGG8GXO
         HUag4DDSYcvLMmLFUFqJX8V8RlUHKyDne//IrAyA1a0bVgn9BzORzJdgkFDj7/IoME7I
         sVcrZ9pwgg2z9OjcrCMNER6hdxQi5g8jG3sCh//7DtNxNvBCLp20k2PFeRfiZjOwhIQM
         innVRx4Kp1oecs+ho+SxZNyzyopZiGvhciyu3l7jvJdqfriFplsvXC5nv6UBRrQLV3fd
         vqmA==
X-Gm-Message-State: APuU4Z8r+Rg9+1YFPfRArEO3S5QOKEJRmPPNNd/xHeNmlIO6MNWps9yB
	jk7lq4rqtwVI28YJk8XWtXFqylGRhzFnNsCXpNls+py/sPmns/QmxiUtuSP3NO18V/EqkwOJ/7Y
	gq/lIEThNBsxzo0jIcXREMWqJxsZU20fMiIeUFbqrjWCtHoanIvBe34Wjhuai9QkXQPCwZaRNEw
	cRCEYBZ/s5yLhbzeKPBZU37boThdYkySO+ZUL3uUXv+rkUg8QWXN4=
X-Gm-Gg: AZFdTZfgZPchscSAfVzLOijpfUUWpKmn4tVOeM4/dAk6tVgzSV5B0NWGf98JNMt8iir
	8EniaXZM0ib2CeMWoRys8Anw3abJkevnmPuDC8az1QZGxcyyXa6U4MQfPfjOaK029/BMvWUq4T/
	gmJLNaoRSmA6zbz2MOMH2xsYMo5H+uGXh3MAmT/h9Ehx4fLkE1KhWANVzSLofNj6Skym+PyTEJv
	rS9EvqmQyvuEnzn5kixOw==
X-Received: by 2002:a05:6820:55d8:10b0:71b:85a5:c1c9 with SMTP id 006d021491bc7-71b85a5cd11mr15379247eaf.48.1796237016182;
        Wed, 02 Dec 2026 10:43:36 -0800 (PST)
X-Received: by 2002:a05:6820:55d8:10b0:71b:85a5:c1c9 with SMTP id
 006d021491bc7-71b85a5cd11mr15379232eaf.48.1796237015743; Wed, 02 Dec 2026
 10:43:35 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202183415.22149-1-robin.clark@oss.qualcomm.com>
In-Reply-To: <20261202183415.22149-1-robin.clark@oss.qualcomm.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:43:24 -0800
X-Gm-Features: Aa3M54q_nRteHy1wIzgKF5_4GibyUXTGPdXt0VZghFM98J7EsOl__ODtPiTC6QY
Message-ID: <CACSVV01bP4BtXrUbirnVONzWs0C60shydg=_vVho0yJH54Jpjg@mail.gmail.com>
Subject: Re: [RFT PATCH] drm/msm: Fix separate_gpu_kms for multi-gpu
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX1YUyNi7ZzbbA
 WgNf6h9bQoBxZPDFM/4jCEMXOoDkLH8eJO5sAImhgTu7JQVPeBMt5hz20OWm7D3BfJ+VFkMKV41
 4zYBUrtU0gp2kfWXsFstllEtWnRabK8=
X-Proofpoint-GUID: VGEmgJWLbI35n-cWjNdEXbi8zfxnhCF3
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b1066d8 cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=ov3GcAYYnFSA1WnYjN4A:9
 a=QEXdDO2ut3YA:10 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-ORIG-GUID: VGEmgJWLbI35n-cWjNdEXbi8zfxnhCF3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NCBTYWx0ZWRfX67i4N1z2O63w
 hU0/Nc3PhPWmd1qaJvxLrq8CLCVNypvrTJ733Y0si/L4hfTHVHvwOhAlXPSPDMrf9ohRYoadNTn
 +DXltMp1J2NRaNA08+k/DGXHwmBEC3/rQ4Cvnca0lfODQWD8cDPkNFyZxeBY+eNEFl+YGO/evsS
 DDOU8Q+xyBFa12p1iFVV0hTQSyVnvjNg0MQk0j4aejn2jY+g5AqJVQ4DjWc7pXwgsnTjsQ42Nv+
 l0iYZDFBL6QV6C8kVjezR2ccE1jKGa57YmdzMHlx+dDIaymHLrKW3s+SFkeAQTpoe0ulzH4VCuj
 dufiYt8kKxKQH8S9B/mTgg6dqzpU9KESnYeWDo0qWjs1iWcRnMhwy7ctUgRJfjInesxYeW1RLGN
 oa+Gu9rFcDp0utqM2a7lPV9u2MrXVDigzWyrUAvhMKvJcXlFCnF/3zSQ47+vu2yRJcP3ITkhJSv
 N5OKgizvmAETMaN6gqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020074

On Wed, Dec 2, 2026 at 10:34=E2=80=AFAM Rob Clark <robin.clark@oss.qualcomm=
.com> wrote:
>
> The default of auto-pick was not handling the case of multiple GPU
> devices.  Handle this by matching GPU and DPU devices, so if a SoC
> has an equal # of display and GPU devices, they get paired up one-
> by-one.
>
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> ---
> I don't have such a device at hand.  But this at least works when
> there is a single GPU+DPU.  I'd appreciate if someone could test
> this on such a device.
>
>  drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c |  7 ++++--
>  drivers/gpu/drm/msm/msm_drv.c            | 28 ++++++++++++++++++------
>  drivers/gpu/drm/msm/msm_drv.h            |  8 +++----
>  drivers/gpu/drm/msm/msm_mdss.c           |  7 ++++--
>  4 files changed, 35 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c b/drivers/gpu/drm/m=
sm/disp/mdp4/mdp4_kms.c
> index ad08a040982f..e3d27e0020a0 100644
> --- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
> +++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
> @@ -16,14 +16,17 @@
>  #include "mdp4_kms.h"
>
>  static const struct of_device_id mdp4_dt_match[];
> -int msm_count_mdp4(void)
> +int msm_count_mdp4(struct device_node *target_np)
>  {
>         struct device_node *np;
>         int count =3D 0;
>
>         for_each_matching_node(np, mdp4_dt_match) {
> -               if (of_device_is_available(np))
> +               if (of_device_is_available(np)) {
>                         count++;
> +                       if (target_np =3D=3D np)
> +                               return count;
> +               }
>         }
>
>         return count;
> diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.=
c
> index cd59daa02bf9..49bac1ec64db 100644
> --- a/drivers/gpu/drm/msm/msm_drv.c
> +++ b/drivers/gpu/drm/msm/msm_drv.c
> @@ -98,14 +98,17 @@ static inline bool msm_gpu_node_present(struct device=
_node *np)
>         return np && of_device_is_available(np) && adreno_has_gpu(np);
>  }
>
> -static int msm_count_gpus(void)
> +static int msm_count_gpus(struct device_node *target_np)
>  {
>         struct device_node *np;
>         int count =3D 0;
>
>         for_each_matching_node(np, msm_gpu_match) {
> -               if (msm_gpu_node_present(np))
> +               if (msm_gpu_node_present(np)) {
>                         count++;
> +                       if (target_np =3D=3D np)
> +                               return count;
> +               }
>         }
>
>         return count;
> @@ -113,11 +116,10 @@ static int msm_count_gpus(void)
>
>  static bool msm_separate_gpu_kms_auto(void)
>  {
> -       int gpus =3D msm_count_gpus();
> -       int display_subsystems =3D msm_count_mdss() + msm_count_mdp4();
> +       int gpus =3D msm_count_gpus(NULL);
> +       int display_subsystems =3D msm_count_mdss(NULL) + msm_count_mdp4(=
NULL);
>
> -       /* Single card if there is exactly one GPU and one display subsys=
tem */
> -       if (gpus =3D=3D 1 && display_subsystems =3D=3D 1)
> +       if (gpus !=3D display_subsystems)

possibly if # of gpus !=3D # of dpus, we should match up the first
min(gpus, display_subsystems) and create singletons for whatever is
left over

BR,
-R

>                 return false;
>
>         return true;
> @@ -125,7 +127,7 @@ static bool msm_separate_gpu_kms_auto(void)
>
>  bool msm_separate_gpu_kms_components(void)
>  {
> -       if (msm_count_gpus() =3D=3D 0)
> +       if (msm_count_gpus(NULL) =3D=3D 0)
>                 return true;
>
>         switch (separate_gpu_kms) {
> @@ -1105,6 +1107,18 @@ static int add_gpu_components(struct device *dev,
>         if (!np || !msm_gpu_node_present(np))
>                 return 0;
>
> +       unsigned disp_idx =3D msm_count_mdss(dev->of_node) + msm_count_md=
p4(dev->of_node);
> +       unsigned gpu_idx =3D msm_count_gpus(gpu_np);
> +
> +       pr_err("disp_idx=3D%u, gpu_idx=3D%u\n", disp_idx, gpu_idx);
> +
> +       /*
> +        * If we have multiple GPUs, we should match the N'th GPU with th=
e
> +        * N'th DPU.
> +        */
> +       if (disp_idx && (disp_idx !=3D gpu_idx))
> +               return 0;
> +
>         drm_of_component_match_add(dev, matchptr, component_compare_of, n=
p);
>
>         struct device_node *gmu_np __free(device_node) =3D of_parse_phand=
le(np, "qcom,gmu", 0);
> diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.=
h
> index b65702ac0140..63d9ded69bb7 100644
> --- a/drivers/gpu/drm/msm/msm_drv.h
> +++ b/drivers/gpu/drm/msm/msm_drv.h
> @@ -394,11 +394,11 @@ static inline bool msm_dp_wide_bus_available(const =
struct msm_dp *dp_display)
>  #ifdef CONFIG_DRM_MSM_MDP4
>  void msm_mdp4_register(void);
>  void msm_mdp4_unregister(void);
> -int msm_count_mdp4(void);
> +int msm_count_mdp4(struct device_node *target_np);
>  #else
>  static inline void msm_mdp4_register(void) {}
>  static inline void msm_mdp4_unregister(void) {}
> -static inline int msm_count_mdp4(void) { return 0; }
> +static inline int msm_count_mdp4(struct device_node *target_np) { return=
 0; }
>  #endif
>
>  #ifdef CONFIG_DRM_MSM_MDP5
> @@ -420,11 +420,11 @@ static inline void msm_dpu_unregister(void) {}
>  #ifdef CONFIG_DRM_MSM_MDSS
>  void msm_mdss_register(void);
>  void msm_mdss_unregister(void);
> -int msm_count_mdss(void);
> +int msm_count_mdss(struct device_node *target_np);
>  #else
>  static inline void msm_mdss_register(void) {}
>  static inline void msm_mdss_unregister(void) {}
> -static inline int msm_count_mdss(void) { return 0; }
> +static inline int msm_count_mdss(struct device_node *target_np) { return=
 0; }
>  #endif
>
>  #ifdef CONFIG_DEBUG_FS
> diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mds=
s.c
> index fb0261ae9c78..a320345a5736 100644
> --- a/drivers/gpu/drm/msm/msm_mdss.c
> +++ b/drivers/gpu/drm/msm/msm_mdss.c
> @@ -77,14 +77,17 @@ static int msm_mdss_parse_data_bus_icc_path(struct de=
vice *dev,
>
>  static const struct of_device_id mdss_dt_match[];
>
> -int msm_count_mdss(void)
> +int msm_count_mdss(struct device_node *target_np)
>  {
>         struct device_node *np;
>         int count =3D 0;
>
>         for_each_matching_node(np, mdss_dt_match) {
> -               if (of_device_is_available(np))
> +               if (of_device_is_available(np)) {
>                         count++;
> +                       if (target_np =3D=3D np)
> +                               return count;
> +               }
>         }
>
>         return count;
> --
> 2.56.1
>
