Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796570381;
	b=KTd1hb8iHgWX+CjHulmE4iupkaI4GSnZKYKFF4ezTxjChU9jViJJ7D/3bEIJfY+IVona
	 ksaMqqOr8CqArR5UebLnFavzs5AdAsev/RSsaoRT9YeFZnR3vW7A23YsO95EbyTDL/f6c
	 rp6i0qAUd/hyLeUwJXUfgKaB7k8AU93ztlIXGrlwRNRNzr2Ysxsaxk9CaULGXTXup3ZV+
	 rW/09KmyMOfMvpNTaWy+b8iiV0j9bTvete+wSiBu+UdWGxhT62DTkU8gp4uwq7Q8JlJt6
	 zLshVVmb7E1AEYHzklDkyaiSXITdsgZAAWkFC9CFXs6u4Ez5QJcvXsjeog+o/P9GyzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
	b=kaScj4XxeNipprnmcYw9ukyNSHC8Rbk+wZi0W13qbL+4eRh27PHWpN9PuwUNMYaNoMfx
	 pvoWNPHexwsYfbKwvPmBlkvpkmQTrQECqv1nxFj9MkAAjTBFopQKbqM9F+QpCR7ht0ZSL
	 suiAXE635rGuHxhoiaGrg3t5rWt2jZ/YGEd03jkk9gCz75W+4eq79dFsCSm3PDdevqhGG
	 wGXM2mvNXAXlVCc71oQ57aaonsXty7HE7aR2ewPOpxzpEwK7JaRJmB3G5sKVjop45mjdJ
	 WN1cE4xmF2ZHzvjwsTFaQbhrsBWMp7yk2TuNmCGm/DIibihN6DdVkHvTY28cD1WsosQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwLVNmj5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6rk19KI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E5C606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 15:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwLVNmj5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6rk19KI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6Da9Ym3926990
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 15:19:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=; b=cw
	LVNmj5Jtp0sQzYwIkWcyUZx3XZr6WsY9o4nZvFmf50+rd1EgVWoA1+AVPIiMOc4O
	fWtNdQ3BgsBjFCRU1i/XTi9MC4GSWkhlvL4Fh0bp8tcq6s+4UpJklnYUr7EzUqMz
	cHuJPVxrIO0MAvFgXtIrSldid7JZnqucV1oa/28z//89QmFt2DWysqguwPxcpW2G
	dOyV6jjD4mLQ4HDJDq7UqlIbJuE46+OBgF5FpqhigTjBYqIieQzV/zoQaIdS21OW
	Kdz0CTABuWPpO8VB72boqBLXAAXsuAzrGXW+zhX5ZBDs6kVVqqSANB4djLbVBTQa
	BBTevdQ1xDM8CwM9w8+A==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8bswr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 15:19:39 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-49e379ab077so2493254fac.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 07:19:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796570379; cv=none;
        d=google.com; s=arc-20260327;
        b=rSihlqIfVglHO+eC740xkoqIwZ0UTvCFxzReoxtzeXG5JTWmGRc/lDH5rc8GkMPujI
         +Xii9OWDcF7a7GRaCyCPXYE4ZHR9QIY6MQbbuH9YZKiGRr8TrODS5zB68FSImehZauA0
         yH6KSNm6wpARPU83Cq+iRSNV5XxDzv+Z9ShNx0Cvwjyur2Ifgo0VdbNfx34WAGSj8vxJ
         lZ9ht0IowXrUQ6Im7a0JfDKQv0WKiogSK31dICVqIV4UE4OENEmrPDtmmxj1hhAoaW+S
         jMGedZgbrzpc8v/dySrkEGTWwWnpJNvrzPTmOPJKMjlFmslYBv9T6JKoz9HgG+fHYLtf
         Cd7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
        fh=mYleES1/XwCrhTJaSE6NowBUMxiJ8EqrA3uNiyZWgVQ=;
        b=JVynPnnMZEARUiSJaUbkMBq65ovi5/9uxtW5KRflu1hqLb/fUamEBqUfZmwsSUyqlC
         8iuzX5UoCWUXfMI6R1Bo4HYCUeNiCAv02g4yOOWbCYWHLnuQ5Zdl2i51NHTlfyse8OV4
         AgkXBvCRWqFdMNO71GQ2uS968llmeCby5AsIPgzC0rgmG6IypS6YMavbf2SkMn8S9uIN
         xM5mQegwi4ur/k377wyQIrEjxoXCB0tztTVIEIhh8ozMhjOpV8DWu940tHGKx8YE0Ufp
         OgpJyKnmDkX7aWdJan2VgZyKbzXC8uqjHPpBAIf8R1icqcSNuNgL7stczjRbMO/7n2OO
         M+Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796570379; x=1797175179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
        b=c6rk19KIZNFHBsgPdye8xm115+0bBvP/f848WGMDKMGMppf1MIL8/MnJQ1ZkH0MaIW
         629RJTRw/6h6qQ3w5tkgifepnhgOqV/FnuguKGgKTC4WwznTGk5X1uTCTFRCiBwiPvQu
         qXx8bXN8JfpoXU5VazhAUxkcK17Acb8DB+R/Jk4Y9JANGLGTOh04hApA7ZuT0NHjv7ka
         DBSycwYZvUI8iK7IAFb4it2YA52jLas+nXVKYm/B13jxyW/lvdAHGJVO9X3GDRTgQ+X1
         asPbkTpME5x3PNUV8qU+66sJamo+kRxPKIGwos6ueix8Ae374rbCQZlNW25xYyNTijqT
         y+2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570379; x=1797175179;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
        b=pen84v3Wg2IbXcJqiTOEKZugMn5fn9e+rv+6ZALOLqHwqKCXWO5YFObd/HgoyBxlSW
         bMkc3ngbjqcQrCdwJZSw03QnDER+yssEfHRVVWv5cvcyOOz+YJtpVN4luM0yb0gUOqOl
         we5WUMEqmBeKiOcytx6iwKHss5eNHLs9OmEFNwczB1L0JvVIvO45bDDgd+Dc7nvKVW9Q
         7ZGzPd5s6XsTN0ZoGsUDfJGjBkNp6re+wb6/IQKK7SoNy6oPzkAQVcFN/svUmy04dDwl
         i8DxrdRxtwaA+avKqC0OBYytYauhUFCxF4bZFyB5Eg5xhsIooEnTS6nbwtTBZX0TiHUa
         VzXg==
X-Forwarded-Encrypted: i=1; AL+hErHEFqcYmhHo2Q9GWcOHsrXpUzJZrrVcSg4Mwx5xMezB/J3iHk4dEBqdSslxgdwxzjZmtqsmfNNReQVOu0Ka@vger.kernel.org
X-Gm-Message-State: AB4q+uGFP5zdH0ixxYJjIzs4Wdwpb1IcsMYF72+wI1OmB7YyMGyneWvz
	XA+Perh5XXxxBW2JT+iU5xxHp/ea/0nj8oqupWm5qpddnhglrviU1ZUgxvThymW2WGipO6s5ks3
	B+HLJ/P/6F5P/HASs8UUCNVQ4CwSnrjd9lsoVXZAMlYm4c/hNRqMOXc8UKnaBzIjClGVhaEzV9S
	ottTtDOQfGavRfZ7iNU66Id0rrmJTI2V8nfHdUTVWLQHc=
X-Gm-Gg: AZFdTZfaEcXVbw6auwf5fvM0YxfwptIvn/NXvAO/wCskCIWTxa6t+3GsPFrpCA+bw7R
	9WW8IwNkKU39lhp4Rxby9OG9FWJgKtDlKm2j8Zxu6eCUa33hjlpBiygwMpDtiGaBeZUHrDITvWp
	iLOLPhJMFlJufn0KlfBtjw7gvNEWZXHxYtgua59r0fU742Pt8brAMOfe1g1RIYNv+khBU0T9VY8
	ml0M2c2nkEY/XvDGMjFqw==
X-Received: by 2002:a05:6871:e7c7:b0:483:67d7:e045 with SMTP id 586e51a60fabf-4e3d5d3585bmr6968822fac.17.1796570378711;
        Sun, 06 Dec 2026 07:19:38 -0800 (PST)
X-Received: by 2002:a05:6871:e7c7:b0:483:67d7:e045 with SMTP id
 586e51a60fabf-4e3d5d3585bmr6968812fac.17.1796570378262; Sun, 06 Dec 2026
 07:19:38 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260916-vblank-deadline-lock-v1-1-df377ba7f184@oss.qualcomm.com>
In-Reply-To: <20260916-vblank-deadline-lock-v1-1-df377ba7f184@oss.qualcomm.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 07:19:26 -0800
X-Gm-Features: Aa3M54obOXYbPUEXcjUbBADzmTI2UVlrP0fmKSOjuqoXNboLUQoPcDzB4n9D9qI
Message-ID: <CACSVV03Yze--TVcQbWHT3OgD_G2xqNHqC05Y3Ce16qAtNEZRmw@mail.gmail.com>
Subject: Re: [PATCH] drm/vblank: serialise drm_crtc_next_vblank_start() with vblank_off
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Simona Vetter <simona.vetter@ffwll.ch>,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA0NiBTYWx0ZWRfX8dOq9r9t0q7a
 +qaIDO4ncDDAV/BVGP+Pydy1XDuRNNJX2MiKRyIoz9Kkfww0e1cBE8yQYw4pGzLktMeptnHAGzs
 7Ipveanwhm5/WUgevIfZErei7STFxXs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA0NiBTYWx0ZWRfX9XO17HqCoPXb
 6tF4QyraFTgxPY6nB5dXCaeuPubP4H6yasQHkHaqmtgEl6wweEn1sJZYTugPTxirqJQCEMTFRHU
 CsPpz+7DwVyj/DxRdu0FJg91N2qOdSFDSFigYLpju8QWeuAd3FEhAuD20z9QGijdulbNSgI54/N
 8Y+Dm/TlsjwYJ38sUaqPfoF9H2bgitctDOTXqi7T0/QfSLJ2Pg/T64FkWR/DiSabIGMYBThQmMP
 wjB8f8u/oP6sBUGjCwKyMXcrpyEzxWXAkDIwI6qmFOusbLjBXUw9FE+BACon5c0tT0/2taj4DrB
 Y9Rv4UoYP76B/XgWArRtay927Xoi80utRzgI5/8PiSJahXknn4vWKNC1gqv42Z1JcLe0o31lYdA
 EPBRy0bfIpVHpstYF6UFFvx6r96S+viAORxfncl3+hxxBrBnAg4KPqfgZ/+BK+7Rj9YQ0WKCrlG
 Vn8OpakoME0GBFIT7tQ==
X-Proofpoint-GUID: icQGrpORNOawD2hysdppstfCnKd9Jipj
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b157d0b cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8
 a=tv1BehGJofA6v5rdmMkA:9 a=QEXdDO2ut3YA:10 a=eBU8X_Hb5SQ8N-bgNfv4:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: icQGrpORNOawD2hysdppstfCnKd9Jipj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060046

On Wed, Sep 16, 2026 at 6:22=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> drm_crtc_vblank_off() zeroes vblank->hwmode.crtc_clock to arm the sanity
> check in drm_crtc_vblank_helper_get_vblank_timestamp_internal(), which
> asserts that an atomic driver never asks for a vblank timestamp while the
> mode timings are not set up.  The only caller that can ask for one outsid=
e
> the vblank machinery is the fence deadline code, and it decides from atom=
ic
> state rather than from the vblank state:
>
>   msm_dpu ae01000.display-controller: [drm] drm_WARN_ON_ONCE(drm_drv_uses=
_atomic_modeset(dev))
>   WARNING: drivers/gpu/drm/drm_vblank.c:756 at drm_crtc_vblank_helper_get=
_vblank_timestamp_internal+0x310/0x380
>    drm_crtc_vblank_helper_get_vblank_timestamp
>    drm_crtc_get_last_vbltimestamp
>    drm_crtc_next_vblank_start
>    drm_atomic_helper_wait_for_fences
>    drm_atomic_helper_commit
>    drm_mode_cursor_universal
>    drm_mode_cursor_common
>    drm_mode_cursor_ioctl
>
> set_fence_deadline() skips CRTCs that need a modeset or are not active, b=
ut
> both of those describe the commit it is called for.  A cursor update on a
> CRTC that a concurrent, already swapped in commit is taking through
> drm_crtc_vblank_off() has neither flag set, and that commit runs in paral=
lel
> by design: drm_atomic_helper_wait_for_fences() is called before
> drm_atomic_helper_swap_state(), i.e. before commit_tail() waits for the
> previous commit.  kms_cursor_legacy@long-nonblocking-modeset-vs-cursor-at=
omic
> hits this window.
>
> drm_crtc_next_vblank_start() cannot spot it either.  It guards on
> framedur_ns and linedur_ns, which drm_crtc_vblank_off() leaves at their o=
ld
> values, so it walks into the timestamp query anyway.  Nor would testing
> crtc_clock there be enough on its own: both it and the query read state t=
he
> writer may be changing underneath.
>
> Take vblank_time_lock across the check and the query, and take it over th=
e
> store in drm_crtc_vblank_off(), so the two cannot interleave, and reject =
the
> call when the mode timings are gone.  Every other reader of hwmode alread=
y
> holds this lock, drm_crtc_accurate_vblank_count() already calls into the
> same timestamp path under it from process context, and it is the innermos=
t
> of the vblank locks, so nothing nests the wrong way round.
>
> This does put the driver's get_scanout_position() callback inside an
> interrupts-off section on the atomic commit path.  That is the same cost
> drm_crtc_accurate_vblank_count() already pays, and it is bounded by
> DRM_TIMESTAMP_MAXRETRIES.
>
> Fixes: d39e48ca80c0 ("drm/atomic-helper: Set fence deadline for vblank")
> Reported-by: Rob Clark <robin.clark@oss.qualcomm.com>
> Closes: https://gitlab.freedesktop.org/drm/msm/-/merge_requests/243#note_=
3662857
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>

> ---
> Rob spotted this splat in the drm/msm CI on a sc7180 trogdor board, in
> kms_cursor_legacy@long-nonblocking-modeset-vs-cursor-atomic.  It is not
> msm specific: the fence deadline code queries the vblank timestamp based
> on atomic state, which says nothing about whether a concurrent commit has
> already taken the CRTC's vblank down.
>
> f2c7ca890182 ("drm/atomic-helper: Don't set deadline for modesets") fixed
> the case where the commit doing the query is itself the modeset.  This is
> the other half of it.
>
> Reproduced and tested on an SM8350 HDK: the WARN fires on the first run o=
f
> the subtest without the patch, and 20 consecutive runs are clean with it,
> with CONFIG_PROVE_LOCKING=3Dy.
> ---
>  drivers/gpu/drm/drm_vblank.c | 20 +++++++++++++++-----
>  1 file changed, 15 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_vblank.c b/drivers/gpu/drm/drm_vblank.c
> index f90fb2d13e42..2984ce3b68ed 100644
> --- a/drivers/gpu/drm/drm_vblank.c
> +++ b/drivers/gpu/drm/drm_vblank.c
> @@ -1020,28 +1020,36 @@ EXPORT_SYMBOL(drm_crtc_vblank_count_and_time);
>   */
>  int drm_crtc_next_vblank_start(struct drm_crtc *crtc, ktime_t *vblanktim=
e)
>  {
> +       struct drm_device *dev =3D crtc->dev;
>         struct drm_vblank_crtc *vblank;
>         struct drm_display_mode *mode;
> +       unsigned long irqflags;
>         u64 vblank_start;
> +       int ret =3D -EINVAL;
>
> -       if (!drm_dev_has_vblank(crtc->dev))
> +       if (!drm_dev_has_vblank(dev))
>                 return -EINVAL;
>
>         vblank =3D drm_crtc_vblank_crtc(crtc);
>         mode =3D &vblank->hwmode;
>
> -       if (!vblank->framedur_ns || !vblank->linedur_ns)
> -               return -EINVAL;
> +       spin_lock_irqsave(&dev->vblank_time_lock, irqflags);
> +
> +       if (!vblank->framedur_ns || !vblank->linedur_ns || !mode->crtc_cl=
ock)
> +               goto out;
>
>         if (!drm_crtc_get_last_vbltimestamp(crtc, vblanktime, false))
> -               return -EINVAL;
> +               goto out;
>
>         vblank_start =3D DIV_ROUND_DOWN_ULL(
>                         (u64)vblank->framedur_ns * mode->crtc_vblank_star=
t,
>                         mode->crtc_vtotal);
>         *vblanktime  =3D ktime_add(*vblanktime, ns_to_ktime(vblank_start)=
);
> +       ret =3D 0;
> +out:
> +       spin_unlock_irqrestore(&dev->vblank_time_lock, irqflags);
>
> -       return 0;
> +       return ret;
>  }
>  EXPORT_SYMBOL(drm_crtc_next_vblank_start);
>
> @@ -1405,7 +1413,9 @@ void drm_crtc_vblank_off(struct drm_crtc *crtc)
>
>         /* Will be reset by the modeset helpers when re-enabling the crtc=
 by
>          * calling drm_calc_timestamping_constants(). */
> +       spin_lock_irq(&dev->vblank_time_lock);
>         vblank->hwmode.crtc_clock =3D 0;
> +       spin_unlock_irq(&dev->vblank_time_lock);
>
>         /* Wait for any vblank work that's still executing to finish */
>         drm_vblank_flush_worker(vblank);
>
> ---
> base-commit: e6e35979777d646fe3c7c94dca7dd32fb25d45f4
> change-id: 20260916-vblank-deadline-lock-727dc0e182e9
>
> Best regards,
> --
> With best wishes
> Dmitry
>
