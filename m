Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551314;
	b=GT4TSjcBpkEIlZ3DmC+biF+G4ShjIdScZh++AQoNTjq6mJRLID07lOF40iJHyqBes0aP
	 R2PxLKUGQxmExRk/ysipVGaCCxPyLY4ro/a+UEPfNKb0KodN8yJtFQ3sXlDhFS1/u4MR5
	 EAJg/4ckD8V89DNYBnHkrFmPmFsE1f5e2OKqnBwl7m3y+RWsATd9rpe1m3mquMIkJZZen
	 Dhh1cxDhCyZNAIpT0zuuvHDhhC/IvZr//KK1cqyBKKIPdAncWi08EIXg+zPsfsNUVpxIf
	 SMcfsmXm/cduw01l5q8SdDd+84hPw/qIcQjVINtuWLVyzz56vMTcVqdkRUGqQQTiV5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RThqxUzUPo8TQ6IMAasq3AQzXbkMqS0WqDihwZlbofI=;
	b=GFWEOkp1jttRcaZAoOPTnE6yayjTC8JNr9PxXRYgGDKLnaMpAkWVGkyTBBMOy1fVb8XF
	 /qgaAw2jIRJy0Pvy59QUpbP7qlsuFvwvylVu3XwwEHcIRAMc4DKrrncF61efvBVgSywGP
	 dsEGvtgjfj/jSLnTqpFssT/ttUGJTZbEAX/ILqHYsEalW3NgFEtyxOV+uwemVJTwy4O0S
	 9SL0+iRAQObXicy7c53ZBJJbrWLPhsBhKkRXqAy7RQ5YGxrrfBRh19mZSdlzygwS1mJPj
	 cihgR3eQv2Y8qAkGZU73RkCJ+oaZ/O9VoiTOuknx7MlthpKhgPCa0geTkGgJZuhv9LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NN6c9pOL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e/MU5p57";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F26606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NN6c9pOL;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e/MU5p57
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66j9aW4099071
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:01:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RThqxUzUPo8TQ6IMAasq3AQzXbkMqS0WqDihwZlbofI=; b=NN6c9pOLMQEQ3uJ1
	fzTEtwvzX+NkXY8yX4QnwneVWirODmJ/0iL5QCJpMREz7hR/S/R9OrQosTmFAjnh
	9rNfq0BC5Xayhzbwjz9BtIBfC9XEOlhCMi5WgprJ7VhYhZIeoQIZcCO6kd9xn747
	xoB2BDLj13z+APVYruG5/qx+MCZbZd+25J6oGoL8YrjotzD36vPZX8NK6mAhsOi3
	JMkMc7hIMTIdH97VZs0NRhwSIpjAewyKCX1Ne1zgZoZVTnCgWsmNucqVjg8+3bF2
	m09xqOBVhyy/uQ0pdeWPgC7mzXC7uGaSkpIyY1N2Xy9t8I21gg4RmxeIeYOWpnce
	njsFSA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc39qe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:01:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so44682481cf.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551311; x=1797156111; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RThqxUzUPo8TQ6IMAasq3AQzXbkMqS0WqDihwZlbofI=;
        b=e/MU5p57z7wIlE1ChjhCqbbfNHjHpBedwHS0GGsNiNOzG8/rxINAKTBBDdCfVRJBuu
         uuhkqJ4IrBfd1hmFjXqMC7/I1rqqjoxqduVhpjWp/TjBMNC/uGfy/RtV/9XcayZ+vRSH
         pZ83DKSFg7pvVoppeZ01aaGHPYtDayU8uEqLqzjfls9xnd+CXhYtJMMtJuZrcKxdnFKg
         3yU3jrCNRNS0EWI2mm5rIpiJfb7hOBXJ/+ZaXzIgDl40HqoCo8Yv5JjSkjq2VzYCigok
         6+pFsRy2bN30ZA0eD9xKOgfKDKV/pyudUbstHyzWhj+QSW5EhGUdyb6h4q32qiNOtdx/
         pUyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551311; x=1797156111;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RThqxUzUPo8TQ6IMAasq3AQzXbkMqS0WqDihwZlbofI=;
        b=m56SwBCf19WJ0p7QNyRl3zV+sSQtIugCI3OG7nND2z3FH/o+X4c/QWRNIrHif3jlTE
         xKDhZkTxbsnyxZ+2Lir8K1qFvv+uS3Nw+H7pnwg9vQYxanaVEn4t4z735CaiRbdme/LK
         euBxL7YDpVaxLJmKGC57mDh5DHYgCx4q6K2TgVrdlRSVXs23L2HIhdtVNVs+zEC/POH0
         j9fUeNLMZnIeA7196H7KUO+VLHUO6UCTcSkfBC9GoBg4Z3LwZ08YhSHJ77fhrg0aMJKa
         78qVwmigVHflxI9u8OtoC6TZ7GUSYjUQIjMtN3vBfDONGtQi0VlnCHYXd4QdiuNmAVdf
         pqPg==
X-Forwarded-Encrypted: i=1; AL+hErHBC20WM9Dr4pGUP0M/A8uMK4g+/69M5xPTnc6UvnWBGNckr+pMBhWl/6xFpfJ4RClvmclI+7ocBjveKAq/@vger.kernel.org
X-Gm-Message-State: APuU4Z+V/zrI7F+wxDMKjLXA4Y9PaEq31iMkvuax3ayhyGlb9DU1U1hr
	pGj5RzhW60pRdX8+Q7dModZd2doIP8RYJxm9E2hWQ0ZQX0ZtnDc5cL7JHTCoo1uPCByY3m0WcBK
	0ej+LOGSTSRdFSXoy+wI+Td9+OrxfIM0S45SVV/DNJtkvkAuYSIFrvaY2jVS807PswNBL
X-Gm-Gg: AZFdTZdNE3uZ54jhtdsKBf7yQbftyu4ZKjqkftGe3+k39DU+QCN9HAPxIVBnaf0EaQ5
	qRAJBWSF5QVK2a8xWgh575OBfq/RHJP4nOLo+ordSrWRmnzZNnyc/8I/m+N8eZlg52YNYQqsdjn
	oPrDDRxa4gB3sHXQJjClXirJ1REfdrx4cfGZP6tVzxNncJ+OgUBhIAYCjXfS9D7ClA3BRqb2Oqg
	5uPSywftpO7mwlku/nB26fkdEdxRK1XjYTX13o6l5mL+XNC3uxC/KrGNYH0Dto/mn1dTNecolxC
	BslFYeAkm+VR7pujTNgdmfCl+mqXYC7x9cV15va7zcGUyaDyHmUdOPqxLVHSEShuNYUHEmBlYO1
	3WTsx50MvXrcjKNOnod+TRczlTxTFsckH57OeCk5zCBGyxHT8JxoB1olVCPUFGFWsZg71L0NuCt
	a2gvd7/K7fSNklG2AeMsoHNtA+W697KvLQ2yJ2YtWoB+DLsFdiZRVrA5X/upYT
X-Received: by 2002:ac8:5d48:0:b0:55c:c77c:ab18 with SMTP id d75a77b69052e-55e38da25b3mr106109311cf.75.1796551311230;
        Sun, 06 Dec 2026 02:01:51 -0800 (PST)
X-Received: by 2002:ac8:5d48:0:b0:55c:c77c:ab18 with SMTP id d75a77b69052e-55e38da25b3mr106108911cf.75.1796551310797;
        Sun, 06 Dec 2026 02:01:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm28075281fa.12.2026.12.06.02.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:01:48 -0800 (PST)
Date: Sun, 6 Dec 2026 12:01:45 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/dp: read eDP sink caps from .atomic_pre_enable()
Message-ID: <nxk6oopota45gysslqsiiefhu4ji33zuw2v3ch6z66ivdzs5kz@2andrefovqbr>
References: <20261205-msm-dp-edp-hpd-pre-enable-v1-1-deb11e490e62@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205-msm-dp-edp-hpd-pre-enable-v1-1-deb11e490e62@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXzPXVWi/2QU+1
 /6P/CBrvGS6B+Z4BwYwUEScqQGOJbPbITQRCWs3KFXrmAhG4vfmkPsDFj/jH+YM7mEpgaLuOIlY
 scOAd0lzyGFTpLX4drFt6VLasqRHxD4=
X-Proofpoint-ORIG-GUID: Xm2mq-U8aRXZ5yJNjGJD94G-j9-Gc7yZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX9CLS3GXkHa2n
 op8NHxzAgh/nZ6ZpowJRURleOytBAPgPzLNFJcFlh3KOe5hmnT6+MC8tNhHSn9QaBDJfufL/KqD
 vQSvkfi9S3+EDShhQGu841szwi9obrLEWPzTxGN9B5yLhQVUlaBFbDI4toBjy5/TzM/R2TX7mZH
 wupBKo7xyp+wy1nlf+6nt1NIXNqRBamuoGVw/37gYtgtenBZTG3yuH76tdnsibwE3VgZcusyMSe
 k6Yh9XuA1yvuP2ysYocnKH2XjTHWRDSChrGXdaxn9HfN+eJfkpnrOjgsqyo2CttbRiCEwb3+Esz
 uQ36FdhCSu8IVxHc+uDGQ81JqpvfWdsc8EdqxHXKufiogxYeokcmYWC0wl+SZIz3z/NumcM+P2b
 W34ZOTXcFNSN0gT3AHIVJcMM9ITUZwBYqSnkP4oqRwbba79blLixwfzINtEMgM8x2K50irpNnhz
 ZCn1heHeZYFEC1rLiTA==
X-Proofpoint-GUID: Xm2mq-U8aRXZ5yJNjGJD94G-j9-Gc7yZ
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b153290 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Irlo1BN0KXoymyYopvMA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Sat, Dec 05, 2026 at 12:11:03AM +0100, Loïc Minier wrote:
> eDP has no HPD-driven plug event, so msm_dp_hpd_plug_handle() -- which
> reads the sink's DPCD and fills in panel->link_info -- is called from
> the bridge enable path instead. Since commit cd07d6358840 ("drm/msm/dp:
> drop deprecated .mode_set() and use .atomic_pre_enable") the mode is
> programmed from .atomic_pre_enable(), but the eDP plug handling was left
> in .atomic_enable(), which runs afterwards.
> 
> On the first enable of an eDP panel, link_info is therefore still zeroed
> when msm_dp_panel_get_supported_bpp() derives the maximum bpp the link
> can carry from it. No bpp fits in a zero link rate, so it falls back to
> the minimum of 18bpp, and the panel is driven at 6bpc, with visible
> banding and washed-out colours. It stays that way until a later
> disable/enable cycle, such as a suspend/resume, reprograms the mode with
> link_info populated.
> 
> Move the eDP plug handling to .atomic_pre_enable(), ahead of programming
> the mode. The downstream panel bridge's .atomic_pre_enable() has already
> powered up the panel at that point, so the DPCD can be read. The
> matching unplug handling already lives in .atomic_post_disable().
> 
> When exiting PSR, the eDP .atomic_enable() skips the full enable
> sequence, as .atomic_post_disable() skipped the full disable sequence
> (including the unplug handling) when entering it. Add an eDP
> .atomic_pre_enable() that skips it as well, to keep the plug and unplug
> calls balanced; this also avoids reprogramming the mode, which can't
> have changed.
> 
> External DP is unaffected: msm_dp_hpd_plug_handle() runs from the HPD
> path there, well before the first modeset.
> 
> Tested on hamoa (Lenovo ThinkPad T14s Gen 6) and glymur (Qualcomm Glymur
> CRD), which on first boot see their eDP bpp go from 18 to 24 and 30
> respectively.
> 
> Fixes: cd07d6358840 ("drm/msm/dp: drop deprecated .mode_set() and use .atomic_pre_enable")
> Suggested-by: Dmitry Baryshkov <lumag@kernel.org>
> Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
