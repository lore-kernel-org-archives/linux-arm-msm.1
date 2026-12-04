Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796404770;
	b=139O/aS9qQawVueI/QFlKAflXIfF+HRILNvYisSbrUOoipIu1sRs/s2D5tY0eSXD+/Vy
	 /Py+VYnh0+QKKKD9NMhDUbYUaeg5spQaUfgYC1njs0b/suQw7mMeYTGmzZU4GxuMGknhx
	 21VvKoqcbM+Czl8I6y+GNDSs+A/Nhvkm9OgCGtUDqJ+jGIGZyZyU0x5F0U/1fRnA0zgT8
	 pvIWUgyVU8+SNIaFFrsdKE/ZDI52rJ7rsjFCSm9ks1eWIrVgUXj/wtJ2QSYYdn89kt2hU
	 8HwrQQ7QzMrFpPhaCLENlKthXQYyToR07NR4wG6b55KC1tEoHkAyWeRjtqc57PMtUVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
	b=2aeBLXisBNaTPeq8wn75++xWaThEo4DKUpVSckJ/PO2SpzyU6R4idMPTUK4UFKkY2yZQ
	 2IJ/DXyHa5VBHaPJ7HH8Go7Jnc/tV4CN7EDs58HHbJl52aNnQdj3Xi/U/GxfS1SjaJDPR
	 xW+giIMTBEezqjtTTTRNS0asetr91iOGL8IdldtoyLE7XIFVq2BoaXsaWzmg/iU5cOdrN
	 c70W4HAaOt78PNJsiQQpkndoP8mTtCbmsPnUgV/CXrmVIoSkg5+8hJRa3y16mC4/Mb8Pq
	 QRA7jMBSGcYh0E8UahHwm7P53pK3r/1XodJs/hoTFPYgvPf8ktSU9AFMp6jy74tgFCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UBllohE9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TG/1w+43";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF650606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 17:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF650606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UBllohE9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TG/1w+43
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQd9a3162633
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 17:19:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=; b=UB
	llohE9yQFWm40p3MZK+YmXUV4djltYZRXoly3l9NJbMjNL4wv+TVzRf/LkPYY54g
	JPINM0LDelDTz8dlSZZ6HpnaE0wreDjyDBfB/2HDKi5/jQTgfPpV9eY3llFo0meZ
	L6UL79bxvJac1GKD4cyhl1wPgi9qsS4VHu26TCv3l6OiPFMy1r0/gSan7EcFdls5
	3QcqQJO2ufjIgdL3PgVhKwXNyO1d09q0e6OR152/Vex2SvNF8XTCLsJNCiEVENu5
	/AVqufH2fWOVF8TPBH/WtEHSY/xaDrVgODVwlPYrFAeI1Y/NtMIu7LZcRI1u1on0
	/6DundIp8FlK6QmWCHkA==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r27q6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 17:19:28 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4a68926c8c4so780825fac.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 09:19:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796404768; cv=none;
        d=google.com; s=arc-20260327;
        b=Qtg1U3CfZOrj7+ZH7foQwffLbX9JVnmGKco8svENr4A/th1vRoI9SnYMYJLfenSdaZ
         UYAuATpZtH7zvs5OSX00jKUZxLR7AmuF1saRSeYd26OsivSoSl2DmYZ2W6PFXtGM4g5w
         1iL6UT73rz9exVCMfu4Hiegf9Bu1+zbyONmgmxqQcaeOMF7MLwMbNlzTayHzMzvGKjPc
         YJkoLJ1sth75zlYVEtOds/S7T2lQ8WFGuHjkpZDR50jIyXrhs0Qn4pRQkU03v/nrKK6T
         w79rbzhS87B8WdSmoYqrafgbHIeaHlY1pN9tDceR2PsTDS3B8XE5shBOFiR3itA/3qBG
         ZqQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
        fh=3g9/Xg+P9TW/AGYkmmZH0oPK53rwYfE5t+wyyTYw1VE=;
        b=T/5juq6kPdBA7xxr2scllO2HgEGdHT9fXvepI6621XUiBvgKr1bdSuo6om0KmMYY8I
         iczyyv7MEaxqmyL/gKDDOhC5kdWQIuV7+NSLysz+NhVpwB6w99NcPyNpisuuZrJTkILq
         zilXWBcG/IiyqsBBSbMFa6B3OCvjZCXgo81nZVgghSJlqNIiPHgWYuPreWlqc7B4P77u
         Z5jOQ2hSFIXKmpa/XoJFSo3gkMmtLohxjZOWFwJNhQlqFzlLKwmXIaRnBYOSJxwrxCMK
         rMk5oQ5juKbdblhAbimW3PNHw648B7IC26C9JVWCqAf2UC3psqSn20VxM5JTS0/sQItZ
         7cdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796404768; x=1797009568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
        b=TG/1w+432nU8OgeG9wwkgQuo+iLwNG5q0/KDJQ0NXwEIZZkydClB4lCzuUeIoP6TAW
         Cttv3iHvyQ1Xh50O33jIM7o2K6kDfgOuakYbUEDsP5dfWGB+0GJvcF3DkAnGuPBF/MKw
         4pWtnZd7LC081dgUHKhmBhX9kT7qHXxCoaX0jsaO6oNVg0FAy7jloCfqVkBLH5+jbd4a
         d0xZFeL+c67tbJBVQc+nWkE/1zHIE+dl+qli+0TLw0dCHXSM/OM7TkAn4flf6toXA2n3
         S0FY/g4qtWJ5hyWE3zAiz5k3UDJyhJePLIjycaf+Y+Pk/w5tJq1g/SKVkx2L25h00YFp
         wDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404768; x=1797009568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5lbZ/idaX7Yoho8HYvwSCytXtDndeZrtLppPVl/oTG8=;
        b=S8b4+OoUN35JqwIYX9o6Qqyc6nvPnZ0dZgYH7YIVZotPDGiNJ9qwWfr10fM6hQJCwH
         g39THrn7lDaFQLqU9zJQvTwzDt4SDv0GLv0+kDFc4lPCP5eEedBAc4UzYa9LnwO6HiAL
         E6T+zclcIYC9RJVnvRDRtgpL4WzAwejQxcHI3+jewjHIEcnNnH1KS4gUAiy60wej6737
         sgcxcwATloLzvvXAK5MgsmsbwPghIIyjN3zWyzjU3qFCI15MnAcg6A1mGbJD/D+2M59Q
         OBUboPTZ5VMQCsws60wm/HBdXjbr+lCbDfC77lBwIdH7mc1rmSetEnorCCCYtTjuxofu
         1aSw==
X-Forwarded-Encrypted: i=1; AL+hErHTqnGAanDdgeJe+cAzTtcB3sOiEoqzkaK7drbK3noXwFG6Kc1YpVyOqLNN0zKS76GUnA17+gWwD/77ivR5@vger.kernel.org
X-Gm-Message-State: AB4q+uFONwKwLfrgO6N2rXfCxqCBtl8Up9vtmRWH0Xj1kOlTqBbJE26O
	A8OMG5pAr9r0uDiZDxauLuMz+m4juJmBtmfVtStTIa6cHvpWUjxmbUm0MxG/VPh824B53pFfixA
	QjgWJjDnavsUdDH9JmD9LdowCdiyz5ZlTDyJcoe44dWwxWroXP2cOTrbe3yVRfzyv+s7ah2hF65
	hnI8uMeujGlkVpUMlmU7DT/N9+lCJo9dFCaRAlCiXUUX8=
X-Gm-Gg: AZFdTZcTiPel0srK0ymgRRA8fd/veEWAMWYC6bQ9cPLe4fesgZNfTvpU/jyzWJNycFW
	EDYpxuDKnePqbxfeJLu1u4z0BnHbOZ/Z7I61DZH1fZqiKlEG+zXUv/CAn9vLYu3avxk3zxdeqJj
	5Yy2N2JcuuuTD/DkE6w4+33sxKPwabIwsoHKfCgNc5PaldiCPO1CxObz5jM1+awZz2b9GpmHUyl
	iGRa2yupg1ro5lq1N2RMQ==
X-Received: by 2002:a05:6870:41d4:b0:4a7:6c8a:f47f with SMTP id 586e51a60fabf-4e3d70ef48emr2425204fac.37.1796404768037;
        Fri, 04 Dec 2026 09:19:28 -0800 (PST)
X-Received: by 2002:a05:6870:41d4:b0:4a7:6c8a:f47f with SMTP id
 586e51a60fabf-4e3d70ef48emr2425186fac.37.1796404767609; Fri, 04 Dec 2026
 09:19:27 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129011759.1025516-1-vlwwwwww@gmail.com> <20261129090012.183245-1-vlwwwwww@gmail.com>
In-Reply-To: <20261129090012.183245-1-vlwwwwww@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:19:15 -0800
X-Gm-Features: Aa3M54p29f6k-TPXxeN1eRPkgmooSc6tXgdDK0HnFVufOhbxFKbmV0FeD4DgMf0
Message-ID: <CACSVV02yAxsUe--kSfdbBU=P-X27AzVk4XdHYPGiiCpE9HfjxA@mail.gmail.com>
Subject: Re: [PATCH v3] drm/msm/gem: defer shared GPU VM teardown until last
 VMA user
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2OCBTYWx0ZWRfX69e37j1VhT8x
 N+qQkFkTxSfqiyFsoUHNZXsMf9EFroPmO/6AGus3ZGF+oq8/cGpjxYgpX84gV3lJkqAYOSxFehP
 +vo+dGRBtz6n+8a98J0yMxkefTVpLQX4QrdqbirLJpY09coZKr10TvSnPvGqiMyQiXLNLb2dAEr
 I0R+6XZhb0D+4iBdipuFsDS94rgHhh6AlxRIMkamAyVyhhPGK+6WomMpWXJtch/KT9Kwgj0fCUN
 wGisrwqBbXeL2yid9vqfGspzbVH71LaW1BMehR07MzkN76D6GBJmOla+z2DWZML1+0/Kfts7hWs
 EwZxgcrkPNlz1rlPNEyCdAhGme9zoDnwD3Y6M9g0uFTzrMNPZW2Z3+a/n+QwmjmGZryjjyJs4X8
 hvHQU6K+BkjSTHIt6oHKj7L7eItY9ZKWeWXQLJBSgb5rHN7lAFWB7m47OB3K17O0FE8GVSvPC8t
 G0ytbzZ/0jY476MSh+Q==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12f621 cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=tJUeW0cSnZiTI3YlG8cA:9 a=QEXdDO2ut3YA:10 a=y8BKWJGFn5sdPF1Y92-H:22
X-Proofpoint-ORIG-GUID: 1QT-h5wHp4T_g9q1KgPpdAVKRjD-ncCP
X-Proofpoint-GUID: 1QT-h5wHp4T_g9q1KgPpdAVKRjD-ncCP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2OCBTYWx0ZWRfX1GPRRSq9oqdW
 lxJkyFP1/w4eLIbD877Gu9X6bV09m0KfltaZtZvifjN4Ot+XECdkt6hK9CQ/0PbY2FzP+mzmarc
 rSwBwhMtUEm9wOwjzJ6uFWrW30QCvOs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040068

On Sun, Nov 29, 2026 at 1:00=E2=80=AFAM Vladimir Bely <vlwwwwww@gmail.com> =
wrote:
>
> On GPUs without per-process pagetables (a2xx-a5xx), every context shares
> priv->gpu->vm.  When a buffer is shared between two processes (for exampl=
e,
> an app and a compositor via dma-buf), closing the handle in one process
> calls msm_gem_close() -> put_iova_spaces(obj, ctx->vm, ...), which tears
> down the single shared GPU VMA while the other process is still rendering
> with it.  On Adreno 306 (MSM8916), this triggers continuous GPU IOMMU
> faults and display corruption.
>
> Skip the per-handle teardown in msm_gem_close() when ctx->vm is the share=
d
> priv->gpu->vm, and instead tear down that mapping in msm_gem_vma_put() on=
ce
> vma_ref drops to zero =E2=80=94 matching how the shared priv->kms->vm is =
already
> handled.  Check has_vma() before waiting on fences or locking priv->gpu->=
vm
> so GPUs with per-process pagetables pay no extra cost.
>
> After waiting unlocked for fences, re-check both vma_ref and fence
> signaling under msm_gem_lock_vm_and_obj() before calling put_iova_spaces(=
)
> so a concurrent msm_gem_vma_get() (or a get/submit/put cycle) cannot race
> with teardown.  Also re-check vma_ref under the lock for priv->kms->vm.
>
> Fixes: 111fdd2198e6 ("drm/msm: drm_gpuvm conversion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
> Changes in v3:
> - Use msm_gem_lock()/msm_gem_unlock() directly in has_vma() instead of
>   guard(gem_lock) so the patch builds on v7.4/drm-misc-next/stable trees
>   as well as msm-next (reported by kernel test robot and Sashiko AI).

guard(gem_lock) should be in linux-next now.. but if you want
something easier to backport, maybe make this a two-patch series with
the 2nd patch converting to guard()

> - Fix the commit subject in the Fixes: trailer.
>
> Changes in v2:
> - Re-check vma_ref after the unlocked dma_resv_wait_timeout() and again
>   under msm_gem_lock_vm_and_obj() for both priv->gpu->vm and priv->kms->v=
m
>   to close the TOCTOU race with concurrent msm_gem_vma_get() (reported by
>   Sashiko AI review).
> - Re-check dma_resv_test_signaled() under the lock and loop if a new fenc=
e
>   was added during an ABA vma_get/submit/vma_put cycle.
>
>  drivers/gpu/drm/msm/msm_gem.c | 63 ++++++++++++++++++++++++++++++++++-
>  1 file changed, 62 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/msm/msm_gem.c b/drivers/gpu/drm/msm/msm_gem.=
c
> index 6ee0e7d14..d224082cd 100644
> --- a/drivers/gpu/drm/msm/msm_gem.c
> +++ b/drivers/gpu/drm/msm/msm_gem.c
> @@ -53,8 +53,26 @@ static int msm_gem_open(struct drm_gem_object *obj, st=
ruct drm_file *file)
>  static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm=
 *vm,
>                             bool close, const char *reason);
>
> +static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
> +{
> +       struct drm_gpuvm_bo *vm_bo;
> +       bool found =3D false;
> +
> +       msm_gem_lock(obj);
> +       drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
> +               if (vm_bo->vm =3D=3D vm) {
> +                       found =3D true;
> +                       break;
> +               }
> +       }

At the cost of an extra get/put, this could just use drm_gpuvm_bo_find()

BR,
-R

> +       msm_gem_unlock(obj);
> +
> +       return found;
> +}
> +
>  static void msm_gem_close(struct drm_gem_object *obj, struct drm_file *f=
ile)
>  {
> +       struct msm_drm_private *priv =3D obj->dev->dev_private;
>         struct msm_context *ctx =3D file->driver_priv;
>         struct drm_exec exec;
>
> @@ -69,6 +87,15 @@ static void msm_gem_close(struct drm_gem_object *obj, =
struct drm_file *file)
>         if (!ctx->vm)
>                 return;
>
> +       /*
> +        * Without per-process pagetables, all contexts share priv->gpu->=
vm,
> +        * so tearing down the VMA on handle close would break other user=
s of
> +        * an imported/shared buffer.  Leave it to msm_gem_vma_put() once=
 the
> +        * last user is gone.
> +        */
> +       if (priv->gpu && ctx->vm =3D=3D priv->gpu->vm)
> +               return;
> +
>         /*
>          * VM_BIND does not depend on implicit teardown of VMAs on handle
>          * close, but instead on implicit teardown of the VM when the dev=
ice
> @@ -105,6 +132,39 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
>         if (atomic_dec_return(&to_msm_bo(obj)->vma_ref))
>                 return;
>
> +       /*
> +        * Without per-process pagetables, every context maps the object =
in
> +        * the shared global GPU VM, see msm_gem_close().  Drop that mapp=
ing,
> +        * and the reference it holds on the object, once the last user i=
s
> +        * gone.  Check has_vma() first so GPUs with per-process pagetabl=
es
> +        * don't wait on fences or lock the global GPU VM.
> +        */
> +       if (priv->gpu && priv->gpu->vm && has_vma(obj, priv->gpu->vm)) {
> +               struct drm_exec exec;
> +
> +               for (;;) {
> +                       dma_resv_wait_timeout(obj->resv,
> +                                             DMA_RESV_USAGE_BOOKKEEP, fa=
lse,
> +                                             MAX_SCHEDULE_TIMEOUT);
> +                       if (atomic_read(&to_msm_bo(obj)->vma_ref))
> +                               return;
> +
> +                       msm_gem_lock_vm_and_obj(&exec, obj, priv->gpu->vm=
);
> +                       if (atomic_read(&to_msm_bo(obj)->vma_ref)) {
> +                               drm_exec_fini(&exec);
> +                               return;
> +                       }
> +                       if (dma_resv_test_signaled(obj->resv,
> +                                                  DMA_RESV_USAGE_BOOKKEE=
P)) {
> +                               put_iova_spaces(obj, priv->gpu->vm, true,
> +                                               "vma_put");
> +                               drm_exec_fini(&exec);
> +                               break;
> +                       }
> +                       drm_exec_fini(&exec);
> +               }
> +       }
> +
>         if (!priv->kms)
>                 return;
>
> @@ -112,7 +172,8 @@ void msm_gem_vma_put(struct drm_gem_object *obj)
>         struct drm_exec exec;
>
>         msm_gem_lock_vm_and_obj(&exec, obj, priv->kms->vm);
> -       put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
> +       if (!atomic_read(&to_msm_bo(obj)->vma_ref))
> +               put_iova_spaces(obj, priv->kms->vm, true, "vma_put");
>         drm_exec_fini(&exec);     /* drop locks */
>  #endif
>  }
>
> base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
> --
> 2.43.0
>
