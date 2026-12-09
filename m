Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796787415;
	b=ZThTfSrwPMoBiKwY9MWnQ06TG8nxRb15v0MoqZA1eZ/+1lBOa4vHr45EOFoO/zMBoNfc
	 lMdOgJJLbaV0CSOA7H3za9++NH1zrIgsjsZDWU6EWW7w/Od5ehw7TfgYnwphWv8npjrl8
	 OMeQtlpDu3X70OabS3yZgEuKEU288Cb92ciL448Ki7vS+k71jZp5DKp5RLjr1onSEFkyb
	 EbKcW10bpP/SjmgW7oZ2iUgtondLUu55Oox8Gw1zpDMrfHQV2253jn1/8ZKjgQQ2PnyeQ
	 MZBD7oZSykD5pOb+ggN14AEMjGBdD8MVP8AFzrrM0TaiQPxrstkmjbCOh6pzYxlKPXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wWmNk+OtT2QJtcEuKtIGSidUMk9sYU8GZeN84LczoyQ=;
	b=oOzDUpYZK9z/4QCOw3xKthFORC1OPo93OgRznTt5oVDBx0NOIo3vgxup1sPSZSHPqCqo
	 xyc9v5x1fhnAI/QOMe5JZnk5F0Sk3Y3yB6WHyq310kjUezc+1qtUWJmpr50poTl+3icZi
	 RHkBu0wR1+6SQ9mendK3j/gO84y8jjo1RAC5+z6yV5tNwIS87a8OeW2U+unKaO62ZsBDz
	 92hR/Sl2jrCMU/Jip5F90JY86T7c1VUE8UjiG+THZv/MuDR9H+H4zyriVnFr6/hG1smXk
	 XdBoIF1zoieUJvdomvm1kq3e7j1fLqcXLw/FXF2wgSzqb31IRiGo8x+BpN6HwHv42Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GvoPFuVR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RN+q0lWD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9FF606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 03:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GvoPFuVR;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RN+q0lWD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkDiE1909548
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 03:36:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:reply-to:subject:to; s=qcppdkim1; bh=wWmNk+OtT2QJt
	cEuKtIGSidUMk9sYU8GZeN84LczoyQ=; b=GvoPFuVR8yyNOx+Cqsb7b3hNGOsCS
	N3ldVJxqBWIHZygqb+6d5fFcsLiW8Tp1npfIMGFoSWPk7NmWYGZUz95Hb6v7FogQ
	PD3xKgH+5u3nMXHvOMn5RuRu+v36ClcSiMNfO5EgbJiRFHtNkPRP9rB17qLc0w/j
	/+Yo731Khg3YjusJ7gbF+GaomYbstuSiWM9FaQLXUD78s2xwRabn80A6wRmbDQVH
	Cku9LlBri85b5bzyKGU1lCDgKt172RLBucuIlVOmWnM/Lq3WZMBeghhlBvVVpgpq
	oni0bp7R7xnhYfkBgeKXcT8kw7KKTK+Zaqy20WEl1kRzH1TqejJnQqh7g==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf21ev6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:36:53 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-451d80641efso480497fac.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 19:36:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796787412; cv=none;
        d=google.com; s=arc-20260327;
        b=MxWrA5GtBH67rtf92mgT5Ulim3QOmC15S/nWtd9Uy9xFA4QsvQPW33eFDbw+LgtzUL
         F7+sw+IyUTH8s7Z/N251FgOLP+ZmBXcObV7iCEShOYtbYlJkB7b37ccTFtdLS1O3soDc
         sS16iVp7fAaVJaGIAksm68MglYaPeZSiZNjOhOAcwTHO0u3KT22P+ae7N2N3s+PtmRr7
         lq0pCTuvGPJ2xaikJQZnLUu/Zp3pTxgjUCYaSmusw5i20ptwAHpDkkLQTSrM+Hj5muCj
         OOGDdYay8PfNA+gutwOxBcIXKsWLw5bg0pSi3XgK1ovKvz5Dt7g5lZn+vyD9bNlN5HaP
         JMvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:mime-version:dkim-signature;
        bh=wWmNk+OtT2QJtcEuKtIGSidUMk9sYU8GZeN84LczoyQ=;
        fh=sfHJwwQqon0cpW5U9wQUSwI48iHePCrynrp8RCvkK3c=;
        b=si66uWf5VKZ7pHmM9xQs3rNh4cS+ONMqAt2aK1Pui8ASj5wIqoWRymZV2ylKTG+NhW
         WOd1KQ9GGCm7J7ao423sbXBH2+9Zx/Tu//HTKByc8K+j8ObAvBRbWTEPd4Aw3NsMnUCb
         B5pHM6ZG0SPTiuVg/rORCv5lvt/ejEfhExClJvjMNkjWc5DoXoHcLLClKaDFXhqw1l+s
         E9whh1Erb1tTwYjMEtC8G+TCB0R5IBJ39mXg6URKTbFYX6mfqY9A4yfmh27Y4StfOX91
         FG1K3/fZtdW4S11K6TxAROkbGoI+p3++MI5IVbXSh1BZQ+j2jD91YFcFYtq4lhy7sryY
         BrgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796787412; x=1797392212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wWmNk+OtT2QJtcEuKtIGSidUMk9sYU8GZeN84LczoyQ=;
        b=RN+q0lWDq9qwpEQSvlJybv5uiw6rP+Bb+QXhhWGQCsaJe9R9sMHscXl4wGFpmNZf6C
         OIuiGDzkisqSLBj7OV4FmhIOZu4aUVsJI/ZiWMUCrIoGYCUkNFrLHqmof5quCmubKxBF
         h8cgFTe2+XVfPwugbwRNfoOy3mcJPAXiQtVv8h/00LfGo3nE4NCzIvNK21vA36Q9qrEP
         hA135Krb6KajNP22NzIlaA1yotBwM52VTjvq2hZ7gdq3Tm0OLLqIY9EB3yzRDikEb8pv
         DXEPKF/kOM0ssdSLu8R0Jyair8LO23IwCZJNurOwpp7u+aupnDcm7xL4t8VBMfanKkPD
         F/iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787412; x=1797392212;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wWmNk+OtT2QJtcEuKtIGSidUMk9sYU8GZeN84LczoyQ=;
        b=s1Olqc+174YnHd4S9VxULHE7S6NQfb7ZO2tg7JVZEofCvNthWxQQe3HOVmFnprfjJX
         +QnPMg6fbkfDfARnPJPrUkzYB2HaRyTojX9oCBFPyaSd5V5V95c7yyk1Gp6r4RQ/6CO5
         MgtzDNa11EyhPXH0K/nBz8fKoJAiWUcBL29YbpA5b0yW/jO2Esd+go7B274aNcCD93AL
         KMFw1bWrn7YYdZmvaOKV20UWeaAH77kZE3uZOSqVVsHnHw7s0l3sDtI9y0mbNfao0+E2
         ccYTa6odtouUm+STYgd8ogI6gPHIqSGaKkSFDeyfOMyFsG8mRrNSTWN8CACq8I8QMZ2N
         2/hA==
X-Forwarded-Encrypted: i=1; AL+hErHBAW3rT9xgM9nIdLKxJasKz47mPv+3kR2IfKz7EBuXuKiFG6d8oKSZ6EmZYXWGVSgN7FIIxh7RJj3/VVNt@vger.kernel.org
X-Gm-Message-State: AB4q+uFZT1dEZh4kKwNuJW31VTa0Ce4IWWIJkB9DBfKW+1KItHTFAzSB
	Jl3aNFkK0qfzsPVdHIB58NxR5rQ60DiUsm+8FAJOf3lx0qYqWe1XBz7U2y3JOvltSfhCFwNVABM
	B1dPrdvPtVzQpOEXLMibWM+lbmEcfQ07ElBK8LwquXXoJ4n4St+aX6DfEru6HNSueD1yCKvYOpD
	REpyRw8L6TvnjmkdH7rdzfiD3QK9DqvBZ+65yQaR5trgc=
X-Gm-Gg: AZFdTZegE/3o46DiaJT/V8FEztqfX+t7e8qOAWOMTQuI1oK4pMb4k4AbG1JYsOVj+JO
	Zh7LIw7XPhloQTkRe2k3zvGNvrFEnFPzwRc1isG3VhXnsM5ts+dWujPsNn8uyq/njx8gUnNpFGr
	FD0yeJsyq4chHm6Z9I9M1fU+dULxZUdSlnL7Pkfm/8JnJaHAPPTArayKRb1550e0M7XNvKesuEZ
	Nr1HJ/uCCUcAxErjmHVWg==
X-Received: by 2002:a05:6870:21c7:b0:475:a153:2dce with SMTP id 586e51a60fabf-4f512316d71mr770093fac.36.1796787412247;
        Tue, 08 Dec 2026 19:36:52 -0800 (PST)
X-Received: by 2002:a05:6870:21c7:b0:475:a153:2dce with SMTP id
 586e51a60fabf-4f512316d71mr770077fac.36.1796787411708; Tue, 08 Dec 2026
 19:36:51 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 19:36:39 -0800
X-Gm-Features: Aa3M54r2a0KFWXBHLumXWj6sjgP_kLSANQi3nJ0d9pV7GWVkCC-DBuq9K0hPw-U
Message-ID: <CACSVV00d6_s2AJV3DEySSA2h5U0brp8mFmrM_41rfYdU2J-vug@mail.gmail.com>
Subject: [pull] drm/msm: drm-msm-next-2026-12-08 for v7.5
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: dVat_1B5cN8e5NOTIHyy7hqHPFrM_vaL
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b18ccd5 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=e5mUnYsNAAAA:8 a=Oo6w7P7a3iZg4MKH_RgA:9
 a=QEXdDO2ut3YA:10 a=vh23qwtRXIYOdz9xvnmn:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: dVat_1B5cN8e5NOTIHyy7hqHPFrM_vaL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxMSBTYWx0ZWRfX4ro7KJFLIUm0
 2balZmCBbHq1/AvTMO17/MXgNvik1DraOj4DWLzFNaNG1bBIsCbzAyBG+43AI1seXJ4JgECRTK4
 s6yeDD4Lyr4rF+BTD1C8Y32iIk+gZpDPmk1krXgLCGMKNJ/UU3Hj52l+rMrLjkBtCiMbcWiml5S
 gIrADjMxPOmjBfvGgOWpgsNDFgpCBsn0yw/88a6agV7AiutRhsd6VA7JV/qBvFaYsfAarfIfCDW
 9S5KBfhrWet4lfKughvS45SZUv0f/g83+6hdFP2Ty6XZcd/TI5RS/nrfbPBpmSQfu+lmt6nBlud
 LAM44GYwUH+anqecT9OPIHZ6ajmnxA8UJwG1jtWGGOxVBajcd9PAdM7SgqQREA73gVlo9AX+p/X
 o27dcyl83XUl/Lf+wxh/JWTPOM7Akw+Hy+FaEoLD85XGunpD3/1B+2yMEbOTdalpvT25rwULMjB
 fcIR9ijyAAnxW7t679g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxMSBTYWx0ZWRfX2nHfT8E13Oqr
 i15jVak8n8+WLcYVPTEQ8ZarDSnWu17Qq3cpojtRRan7KOnSDm16cCpj2Uu1u7CAhN30bdzxmIf
 S7MDRB/hlY/k9pSSJ49KqUJwVPkVUmI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090011

Hi Dave, Simona,

Pull request for v7.5, as described below.

The following changes since commit cdc466fd769b9f29887f5921d2db5b7205120973=
:

  drm/msm/a8xx: Add missing preempt_record_size (2026-11-25 05:31:48 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/msm.git tags/drm-msm-next-2026-12-08

for you to fetch changes up to b1aa8624ea18f29fee8ce2f343071d7f7563c54f:

  MAINTAINERS: Tweak Adreno GPU file paths (2026-12-08 11:47:48 -0800)

----------------------------------------------------------------
Changes for v7.5

Core:
- Validate UBWC framebuffers against their layout and move the UBWC plane-
  size calculation out of DPU
- Separate the compressed P010 and P030 (TP10) formats
- Rework the KMS init/teardown paths to unwind a partial failure cleanly
  (msm, DPU, MDP4, MDP5)
- Order the display snapshot around its worker and fail init when the worke=
r
  can't be created
- fbdev: restore the framebuffer VMA reference and unpin the BO on destroy

DT-Bindings:
- Add SM7250 (MDSS, DPU, DP, DSI) and the MSM8952 DSI compatible
- Add the INT2 GDSC to the Kaanapali DPU and the missing sm6115 AHB clock
- Drop the bouncing sa8775p maintainer entry]
- Document a829, a753

GPU:
- Add a753 support
- Add a829 support
- Attach a driver to the GMU to solve sync_state() pending warnings
- Convert GEM locking to scope based cleanup.h
- Rework IFPC-disable to decouple from sysprof, use scope based
  cleanup.h, and fix spots missing IPFC-disables
- Deal with partial GEM mmaps in fault handler
- gen8 devcoredump/snapshot support
- Most of the re-work to fix DMABUF_DEBUG.. the last part cannot
  land until some iommu fixes are merged
- Keep objects of queued VM_BIND unmaps busy
- Wait for pending VM_BIND jobs when VM is closed
- Preemption aware hangcheck

DPU:
- Add SM7250 support
- Attach the CORE and INT2 power domains on Kaanapali
- Link Glymur layer mixers 4-7 to DSPPs 4-7
- Use a single DSC encoder when slice_count is 1
- Keep SSPP priority order for split planes on DPU < 5.0
- Reject undersized gamma LUT blobs
- Restore dp_phy_intf_sel on sc8180x runtime resume
- Count the pending frame before kicking it off, and don't flush a legacy
  CTL after its interface has stopped
- Add the SSPP rec0/rec1 blocks to the snapshot

MDP5:
- Forget the hardware blocks of a previous bind

DP:
- Add MST support in the controller: channel-slot allocation, ACT and
    VCPF packets, mainlink MST enable, FIFO constant fill, plus the
    link_ready / active_stream_mask rework it builds on
- Validate modes against the trained link rather than the sink's claim
- Fix the eDP rate-set selection and stop the rate-set fallback at the
    lowest table entry
- Stop logging an expected link-training fallback as an error and don't
    gate it on the HPD block
- Drop extra references taken on repeated plug events
- Skip the link teardown after a failed enable (fixes an external-abort
  reset regression)
- Read eDP sink caps from .atomic_pre_enable()

DSI:
- Fix the TX buffer pin leak, the double put of the PHY on probe deferral
  and the stale DMA buffer pointer
- Program PLL_SYSTEM_MUXES on the first PHY enable
- Stop the AHB clock staying enabled across suspend

HDMI:
- Don't put runtime PM in detect_reg() when resume fails

----------------------------------------------------------------
Abhinav Kumar (8):
      drm/msm/dp: add support to send ACT packets for MST
      drm/msm/dp: add support to enable MST in mainlink control
      drm/msm/dp: no need to update tu calculation for mst
      drm/msm/dp: always program MST_FIFO_CONSTANT_FILL for MST use cases
      drm/msm/dp: add support for sending VCPF packets in DP controller
      drm/msm/dp: add support for MST channel slot allocation
      drm/msm/dp: replace power_on with active_stream_mask
      drm/msm/dp: factor out _helper variants of bridge ops accepting a pan=
el

Akhil P Oommen (6):
      drm/msm/adreno: Fix invalid drvdata typecast in adreno_remove()
      drm/msm/adreno/a6xx: Mark cxpd device_link as stateless
      drm/msm: Keep DRM private data separate from GPU drvdata
      drm/msm/adreno: Simplify adreno_probe()
      drm/msm: Always use component model for standalone GPU
      drm/msm: Attach a driver to the GMU

Alexandru Andrie=C8=99 (1):
      drm/msm/dpu: use single DSC encoder when slice_count is 1

Anna Maniscalco (2):
      drm/msm: Add an helper to trigger recovery
      drm/msm: preemption aware hangcheck

Anton Protopopov (1):
      drm/msm/snapshot: Do not keep an error pointer as the atomic state

Arina Kharlamova (1):
      drm/msm/hdmi: Do not put runtime PM in detect_reg() when resume fails

Arpit Saini (1):
      drm/msm/dsi: fix AHB clock staying enabled across suspend

Burke Cates (1):
      drm/msm/dp: skip the link teardown after a failed enable

Dmitry Baryshkov (20):
      drm/msm/dpu: don't flush a legacy CTL after its interface has stopped
      drm/msm/dp: don't take extra references on multiple plug events
      drm/msm: fail the snapshot init when its worker cannot be created
      drm/msm/mdp5: forget the hardware blocks of a previous bind
      drm/msm: unwind msm_drm_kms_init() on failure
      drm/msm: order the display snapshot sources around its worker
      drm/msm: clean up after a failed msm_kms_init()
      drm/msm: let the kms drivers clean up a failed kms_init()
      drm/msm/mdp5: unwind a failed mdp5_kms_init()
      drm/msm/mdp4: unwind a failed mdp4_kms_init()
      drm/msm/dpu: don't tear down a failed hw_init twice
      drm/msm: tear down only a successfully initialised KMS
      drm/msm/dpu: clean up the self-refresh helpers on teardown
      drm/msm/dpu: unwind a failed dpu_kms_hw_init() step by step
      drm/msm/mdp4: disable the vdd regulator on teardown
      drm/msm: drop the runtime PM flags from the KMS teardown
      drm/msm/dpu: fix the comment on the RGB UBWC plane count
      drm/msm: separate compressed P010 and P030 (TP10)
      drm/msm: move the UBWC plane size calculation out of DPU
      drm/msm: check UBWC framebuffers against their layout

Fabricio Akio (3):
      drm/msm: Report no GPU time for a submit killed by hangcheck
      drm/msm/a5xx: Record per-submission GPU time and cycles
      drm/msm/a5xx: Write CP_RB_WPTR under the ring's preempt_lock

Haitao Xu (2):
      drm/msm: Remove dead gpu_ops parameter from msm_drm_init/uninit
      drm/msm: Consolidate msm_gpu_probe into msm_drv_probe

Ian Rogers (1):
      drm/msm/dp: Return MODE_ERROR in dp_display and drop dead eDP check

Ishu Brar (7):
      drm/msm/a6xx: Protect the 0x1c800-0x1e7ff GMU range on A620 and A650
      dt-bindings: display/msm: dsi-controller-main: Add SM7250
      dt-bindings: display/msm: dpu: Document SM7250
      dt-bindings: display/msm: dp-controller: Add SM7250
      dt-bindings: display/msm: Add SM7250 MDSS
      drm/msm/dpu: Add SM7250 support
      drm/msm: mdss: Add SM7250 support

Jean-Francois Bobier (3):
      drm/msm/dp: don't gate link-training fallback on the
controller's HPD block
      drm/msm/dp: don't log an expected link-training fallback as errors
      drm/msm/dp: validate modes against the trained link, not the sink's c=
laim

Jesse Casco (3):
      drm/msm/dp: carry the eDP rate-set selection into the link parameters
      drm/msm/dp: stop the rate-set fallback at the lowest table entry
      drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7

Jiwoo Kim (2):
      drm/msm: Wait for VM_BIND jobs in msm_gem_vm_close()
      drm/msm: Put the VM_BIND queue last when freeing a VM_BIND job

Joonhoe Kim (1):
      drm/msm/dpu: add the SSPP rec0/rec1 blocks to the snapshot

Joonkyo Jung (1):
      drm/msm/submit: make fence_id u32 and split idr error handling

Julius Bairaktaris (1):
      drm/msm: Keep objects of queued VM_BIND unmaps busy

Konrad Dybcio (2):
      drm/msm/a6xx: Polish up the IFPC counter enable
      drm/msm/adreno: Register GPU debugfs only on the primary minor

Krzysztof Kozlowski (1):
      dt-bindings: display/msm: qcom, sa8775p-mdss: Remove bouncing Mahadev=
an

Lo=C3=AFc Minier (1):
      drm/msm/dp: read eDP sink caps from .atomic_pre_enable()

Mahadevan P (1):
      drm/msm/dpu: keep SSPP priority order for split planes on DPU < 5.0

Michael Burch (1):
      drm/msm/dpu: count the pending frame before kicking it off

Michael McAllister (2):
      dt-bindings: display: msm: sm6115-mdss: Add missing AHB clock
      drm/msm/dsi: clear the DMA buffer pointer after freeing it

Muzaffer Kadir (1):
      dt-bindings: display: msm: dsi-controller-main: Add MSM8952 compatibl=
e

Rob Clark (32):
      drm/msm/gem: Add some cleanup.h
      drm/msm: Hold runpm ref in set_sysprof()
      drm/msm: Resume perfcntrs after hw_init
      drm/msm: Rework IFPC disable
      drm/msm: Add cleanup help for disabling IFPC
      drm/msm/debugfs: Use cleanup.h for gpu state dump
      drm/msm: Inhibit IFPC for state snapshot
      drm/msm/gem: Deal with partial mmap's in fault path
      drm/msm: Import adreno_snapshot.h
      drm/msm/a8xx: Export aperture helpers
      drm/msm/a8xx: Add a8xx_aperture_acquire_raw()
      drm/msm/a8xx: Export slice helper
      drm/msm/a8xx: Add missing a850 ifpc reglist entries
      drm/msm/a8xx: Allow nonctx reglist to include GMU regs
      drm/msm/a8xx: Stop getting GMEM_PROTECT from nonctx list
      drm/msm/adreno: Fix PROTECT span length
      drm/msm/adreno: add temporary __maybe_unused
      drm/msm/a8xx: Import generated headers
      drm/msm/a8xx: devcoredump state capture support
      drm/msm/a8xx: Add all CP_PROTECT_PIPE to pwrup reglist
      drm/msm/a8xx: Use CP_PROTECT_PIPE regs
      drm/msm/a8xx: Switch to generated protect regs
      drm/msm/adreno: Remove temporary __maybe_unused
      drm/msm/a8xx: More nonctx list updates
      drm/msm/adreno: Improve AHB error messages
      drm/msm/a8xx: Fixup hw_err_irq messages
      drm/msm: Cleanup if pages_to_sg() fails
      drm/msm/gem: dma_map/unmap_sgtable()
      drm/msm: Extract out map/unmap helpers
      drm/msm: Convert iommu map/unmap to helpers
      drm/msm: Treat !mapped as an error
      MAINTAINERS: Tweak Adreno GPU file paths

Robert Ijtsma (1):
      drm/msm/dpu: sc8180x: restore dp_phy_intf_sel on runtime resume

Sasha Levin (2):
      drm/msm: Use designated initializers for the map_ops tables
      drm/msm: Fix the build without CONFIG_IOMMU_API

Shivam Rawat (2):
      drm/msm/a6xx: Add Adreno 753 support
      dt-bindings: display/msm: Document Adreno 753 GPU/GMU

Shixiong Ou (1):
      drm/msm: Report primary minor index as gpu_mem_total gpu_id

Tyler Baker (1):
      drm/msm/a6xx: fall back to MX when gmxc.lvl has no levels

Venkat Yadlapati (2):
      dt-bindings: display/msm/gmu: Document Adreno 829 GMU
      drm/msm/adreno: Add Adreno 829 support

Vladimir Zapolskiy (3):
      drm/msm/dsi: Fix TX buffer pin leak on command transfers
      drm/msm: fbdev: Unpin the framebuffer buffer object on destroy
      drm/msm: fbdev: Add the missing VMA reference of the framebuffer

Xu Qianhui (2):
      drm/msm/dpu: reject undersized gamma LUT blobs
      drm/msm/dsi/phy: program PLL_SYSTEM_MUXES on the first PHY enable

Yongxing Mou (4):
      drm/msm/dp: skip sink requests while the mainlink clocks are off
      drm/msm/dp: add link_ready to manage link-level operations
      dt-bindings: display: msm: Add INT2 GDSC to Kaanapali DPU
      drm/msm/dpu: Attach CORE and INT2 power domains on Kaanapali

Zhendong Liu (1):
      drm/msm/dsi: Fix double put of the PHY device on probe deferral

 .../bindings/display/msm/dp-controller.yaml        |    1 +
 .../bindings/display/msm/dpu-common.yaml           |    9 +-
 .../bindings/display/msm/dsi-controller-main.yaml  |    4 +
 .../devicetree/bindings/display/msm/gmu.yaml       |   37 +-
 .../devicetree/bindings/display/msm/gpu.yaml       |    1 +
 .../bindings/display/msm/qcom,kaanapali-mdss.yaml  |    4 +-
 .../bindings/display/msm/qcom,msm8998-dpu.yaml     |    3 +
 .../bindings/display/msm/qcom,qcm2290-dpu.yaml     |    3 +
 .../bindings/display/msm/qcom,sa8775p-mdss.yaml    |    3 +-
 .../bindings/display/msm/qcom,sc7180-dpu.yaml      |    3 +
 .../bindings/display/msm/qcom,sc7280-dpu.yaml      |    3 +
 .../bindings/display/msm/qcom,sc8180x-dpu.yaml     |    3 +
 .../bindings/display/msm/qcom,sdm845-dpu.yaml      |    3 +
 .../bindings/display/msm/qcom,sm6115-dpu.yaml      |    3 +
 .../bindings/display/msm/qcom,sm6115-mdss.yaml     |    5 +-
 .../bindings/display/msm/qcom,sm6150-dpu.yaml      |    3 +
 .../bindings/display/msm/qcom,sm7150-dpu.yaml      |    3 +
 .../bindings/display/msm/qcom,sm7250-mdss.yaml     |  361 +++
 .../bindings/display/msm/qcom,sm8150-dpu.yaml      |    4 +
 .../bindings/display/msm/qcom,sm8650-dpu.yaml      |   23 +
 MAINTAINERS                                        |    9 +-
 drivers/gpu/drm/msm/Makefile                       |    6 +-
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c              |   37 +-
 drivers/gpu/drm/msm/adreno/a5xx_preempt.c          |    3 +-
 drivers/gpu/drm/msm/adreno/a6xx_catalog.c          |    1 +
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |  164 +-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |  116 +-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h              |   20 +-
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c          |   32 +-
 drivers/gpu/drm/msm/adreno/a7xx_catalog.c          |   35 +
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c          |  509 ++---
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c              |  148 +-
 drivers/gpu/drm/msm/adreno/a8xx_gpu_state.c        | 1409 ++++++++++++
 drivers/gpu/drm/msm/adreno/adreno_device.c         |   49 +-
 drivers/gpu/drm/msm/adreno/adreno_gen8_snapshot.h  |  576 +++++
 drivers/gpu/drm/msm/adreno/adreno_gpu.c            |    4 +-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h            |   14 +
 drivers/gpu/drm/msm/adreno/adreno_snapshot.h       |  531 +++++
 drivers/gpu/drm/msm/adreno/catalog/adreno_glymur.h | 2307 ++++++++++++++++=
+++
 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h   | 2387 ++++++++++++++++=
++++
 .../gpu/drm/msm/adreno/catalog/adreno_kaanapali.h  | 2317 ++++++++++++++++=
+++
 drivers/gpu/drm/msm/adreno/catalog/adreno_maili.h  | 1882 +++++++++++++++
 drivers/gpu/drm/msm/adreno/catalog/adreno_milos.h  | 1977 ++++++++++++++++
 drivers/gpu/drm/msm/adreno/catalog/adreno_pakala.h | 2161 ++++++++++++++++=
++
 .../drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h    |    4 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_1_sm7250.h |  309 +++
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c           |   38 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c        |   12 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_formats.c        |   84 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |    2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |    1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |  142 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h            |    1 -
 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c          |    8 +-
 drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c           |   71 +-
 drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.h           |    2 -
 drivers/gpu/drm/msm/disp/mdp5/mdp5_kms.c           |   61 +-
 drivers/gpu/drm/msm/disp/mdp5/mdp5_kms.h           |    2 -
 drivers/gpu/drm/msm/disp/mdp_format.c              |  113 +-
 drivers/gpu/drm/msm/disp/msm_disp_snapshot.c       |   14 +-
 drivers/gpu/drm/msm/disp/msm_disp_snapshot_util.c  |    6 +-
 drivers/gpu/drm/msm/dp/dp_audio.c                  |    2 +-
 drivers/gpu/drm/msm/dp/dp_aux.c                    |    9 +-
 drivers/gpu/drm/msm/dp/dp_ctrl.c                   |  365 ++-
 drivers/gpu/drm/msm/dp/dp_ctrl.h                   |    8 +-
 drivers/gpu/drm/msm/dp/dp_display.c                |  279 ++-
 drivers/gpu/drm/msm/dp/dp_display.h                |   18 +-
 drivers/gpu/drm/msm/dp/dp_drm.c                    |   29 +-
 drivers/gpu/drm/msm/dp/dp_panel.c                  |   12 +
 drivers/gpu/drm/msm/dp/dp_panel.h                  |    8 +
 drivers/gpu/drm/msm/dp/dp_reg.h                    |   17 +
 drivers/gpu/drm/msm/dsi/dsi.c                      |   11 +-
 drivers/gpu/drm/msm/dsi/dsi_host.c                 |   15 +-
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c              |  132 +-
 drivers/gpu/drm/msm/dsi/phy/dsi_phy.h              |    4 +
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c          |    1 +
 drivers/gpu/drm/msm/hdmi/hdmi.c                    |    4 +-
 drivers/gpu/drm/msm/hdmi/hdmi_hpd.c                |   11 +-
 drivers/gpu/drm/msm/msm_atomic.c                   |    1 +
 drivers/gpu/drm/msm/msm_debugfs.c                  |   32 +-
 drivers/gpu/drm/msm/msm_drv.c                      |  185 +-
 drivers/gpu/drm/msm/msm_drv.h                      |   12 +-
 drivers/gpu/drm/msm/msm_fb.c                       |   39 +-
 drivers/gpu/drm/msm/msm_fbdev.c                    |    8 +-
 drivers/gpu/drm/msm/msm_gem.c                      |  146 +-
 drivers/gpu/drm/msm/msm_gem.h                      |    5 +-
 drivers/gpu/drm/msm/msm_gem_submit.c               |   24 +-
 drivers/gpu/drm/msm/msm_gem_vma.c                  |   46 +-
 drivers/gpu/drm/msm/msm_gpu.c                      |   82 +-
 drivers/gpu/drm/msm/msm_gpu.h                      |   46 +-
 drivers/gpu/drm/msm/msm_gpu_devfreq.c              |    5 +
 drivers/gpu/drm/msm/msm_iommu.c                    |  226 +-
 drivers/gpu/drm/msm/msm_kms.c                      |   76 +-
 drivers/gpu/drm/msm/msm_kms.h                      |   19 +-
 drivers/gpu/drm/msm/msm_mdss.c                     |    1 +
 drivers/gpu/drm/msm/msm_perfcntr.c                 |   17 +-
 drivers/gpu/drm/msm/msm_ringbuffer.h               |   10 +
 drivers/gpu/drm/msm/msm_submitqueue.c              |   20 +-
 drivers/gpu/drm/msm/registers/adreno/a6xx.xml      |   31 +-
 drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml  |    1 +
 100 files changed, 18796 insertions(+), 1204 deletions(-)
 create mode 100644
Documentation/devicetree/bindings/display/msm/qcom,sm7250-mdss.yaml
 create mode 100644 drivers/gpu/drm/msm/adreno/a8xx_gpu_state.c
 create mode 100644 drivers/gpu/drm/msm/adreno/adreno_gen8_snapshot.h
 create mode 100644 drivers/gpu/drm/msm/adreno/adreno_snapshot.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_glymur.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_kaanapali.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_maili.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_milos.h
 create mode 100644 drivers/gpu/drm/msm/adreno/catalog/adreno_pakala.h
 create mode 100644 drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_6_1_sm7250.h
