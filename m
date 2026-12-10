Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916624;
	b=a5XQ87tSAqixpi3OV8PfSGvd2YD+/SXxH/5WCwg7Ck7sZPzgUauth++YOODCeoqoDjwr
	 lh3EJ2Em+yB1fdeAW+YoVLC4trOHkfKpwY4Og5HUJJvib2MurlFhCet6cv57AN0OZampd
	 cnw07jJDnUADCd2OrVKSMnzQEIrDvUFdHDtUTtwhpBEhb1stMgu7ZF03JUCVpaAOJp0wd
	 6nCwBXZQJmdBkOYvwgmYhGZK03x/mQBL/0UfJJJOJODneQfzYqs+a44Z79fwqr87PjNcb
	 pDfV4ydIoyhu1tR6NhQvbzSnPysMSLNLcrnvCtBaoCXxQirJLBSHbZTNnrh0WRI1BvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=;
	b=cMHGXj5EcH8Sm53THN3Ix8aCuuPZrZIccrDj/Vf06k1G7hwrWk2NemJynln6oZal7QwP
	 v/xa6JLbB/2HB7pOS6N+f6TUceX5s95Jf97uvHWXuy07//4j0HPRuDtlmFdZWkTABmPUu
	 R5WdFfnew54kLsje9b9UZD4Jrj4Go7vLteotPWV7Rx0n2KKSMB9R+FdnIDYk9JHSTkPvO
	 KwaedcgSYWQyqT7+jpvPaVLNYxuhYc6AU0vI2ogZNrD4ljs5LNvusuQFrS8Dh7lyYnYCz
	 tC5luqO6sU8qQG2k6EdXD+Gn2o76FeejIn71bIvWoEWCm67nwIm22wJNCLsuVB1Ge9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejfKeSyq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=It3xlbY4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8705606A33A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8705606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejfKeSyq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=It3xlbY4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACwoV93900656
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=8VoAyRmtkekdUB9LJ6n+73
	jQB/GMbC+oACTu2hgGm/w=; b=ejfKeSyqBznu3v38y9EHAogWuXGWISq9kAoIQB
	E3cVm5EQfDWEPV3I5BHzgrVn2x6BG8xrzAT7dCGW7vwiu9qZMufUkirwR+Y5fyTT
	H8DqsTULAvbfDOGPudFTfp0X+SV+VgW7kAlrnVOKdZOsHqdC61vfGwVcGqFKlHbu
	Zq2z0ExqV/b0vBkHAu1UOHgcPpiIa0ngJKUN138JX4VjwOsG+fhrE9GDSstlHVyY
	9IniVteZ4fCEOcQg6p/+rZYD5+ka+jF3DdEzyumN7Gv0zLQ5VbFJjKpyzC7cEK5N
	oMSjbQRuFI0GGHfjZeQRbiLP6HXlx5S+XqaI62nrIDfeyBpA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjhvbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:22 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99089f9591aso489000241.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916622; x=1797521422; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=;
        b=It3xlbY4baT+2lOWFFzsZ4wmh9BIkwqfaiPDo6N63TBGDvwvBRdyeXWtytSEkIPhNH
         9Zd44MsW4PTN1IQXZxKbvN1JJZyCifn4NAW4g/AkuVfGS5YzXrmjRSEt55hSGjaOxy4E
         yMQIMZZxx1P1ZglGONyw0PmQl7GFw90w5yThrRI0gIpMTr1qkh4pHXLC5bVg5hsLXGRw
         /bH6VO7b6Z1Ei9fWQUL6HgGFj/3DIMMFvLM3z2NAl0PSBjkZmBoJV1Gzf1p4ZQaMeS6r
         xx5+BDABeK7tTl/57Ze+k3A9DobbUek9kel7owLJrQ0zNedjRpiIEYQwN8TIPcFNjU7X
         PsOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916622; x=1797521422;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=;
        b=CW8d6aQuojBS8x5aLW/fB8jV4YwfiuVWQBs08zIGjbtzQbbzSGceKfcrzIv8qZa51j
         MT6VMK0c/u2ZvNsRgjOi0QKLU4Bo7OxffcVUzOf0sX7PXrLlbeqfZl25yB3kyf9RabMX
         QNhF51i1kLBRbWQEI7TAZH1pemqI4WRvp1OLXce4mzAqEiArlT1Z/g69gXU9GjmXxHQt
         nxcwO9cQtauHF2BmWVJo0QRkcrbxXcrZLKFVb7T94gVS1BT24U2+Zspb9OzDps5SehCz
         BeyVvSg24y+UFIM4rWGbpPjEnluPGdqacB+CY8yUPmOd7jTIvvHW8i8iXXlXA4RYBQBJ
         9rEg==
X-Gm-Message-State: AB4q+uEwAPwYnwW30xEvrk6qyNsYPClP6GJB9Q3uPbMWbWdbzB/2Jboa
	E1h4/eHtkS2dbkImeUwvi5p8ctKpnepwojiFUGf9/aYrVbCuJ97hF5XvL0NEI/oEyrphmNl44U+
	M80rgp2dWOdnPP5IV/aZhPzLEEgYr5k41/C1hikwNBGsVtuJx0gMsFrGkr0+pMuyhz7FB
X-Gm-Gg: AZFdTZcHxTQiHoQMAkJP+a/RitJAK+aZJQrLFYFcZIxV+2uejsb3DvePp2B1Zfs27vv
	r6Je4ZrsQES6ac73ikko50C5zgwamGWs2uzWJDTBBRVt0CCVqLWgrd0cQ4NpR0NEuaM73PByScE
	+rpiV559uzMy7yPgNILo+9TG1oRTgqxo7Q+6qXRvj3aEMToKrdydzhzV0MPNzTFuFXu5cDxvwmw
	JZmHKRfCuPoqq6OM/1HvW2vbPM5t9Y1hSb0eeMYWKw6r6F/rLcP0meEA31J9TE4/t+ZWpE8Ej2m
	LxepFV5etfB8Sjh0x8leNFdyDMsL0M3jHyeXn+erp3WxEt3kWSm+P7e/byuKJkB0cTDF28LHkoc
	/6qkfeHaqsMJNPv6Eqvo9WGvkML85cITo4k0ZwWncgT9dPu6uMb1CA5A1
X-Received: by 2002:a05:6102:2912:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7db488787f6mr3790437137.0.1796916621680;
        Thu, 10 Dec 2026 07:30:21 -0800 (PST)
X-Received: by 2002:a05:6102:2912:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7db488787f6mr3790385137.0.1796916620990;
        Thu, 10 Dec 2026 07:30:20 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8656755f8f.15.2026.12.10.07.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:20 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v2 0/2] drm/msm/a6xx: Set the GPU up again after
 hibernation
Date: Thu, 10 Dec 2026 17:30:09 +0200
Message-Id: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OWwrCMBBFtyL5dkqSan18uQ/pRx5TGzGNZtpSK
 d27SbsBYbhw4XLOzIwwOiR23c0s4ujIhS4Vud8x06rugeBs6kxyWQkuS9AHsNGDJw+qmiaIZCA
 i9SEitE5j7FSfGHAR8lRylDYdS7R3xMZNq+leb50G/UTTZ3xetC5Tvusro8i7zSr4/9ZRgIBSH
 nljz4iNrm6BqPgM6mWC90UKVi/L8gNAe7he9wAAAA==
X-Change-ID: 20261023-b4-drm-msm-a6xx-rsc-restore-hibernation-912730e2de2d
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2833;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=Yalkq15dXK+7n9xL6j1NXquJj9jFkNJ4x5Pnnk8aJ7o=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGsWIleYmAdZD8KRLcBgiplg/9nM72cDu5PceA
 glutCicFguJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrFiAAKCRAbX0TJAJUV
 VjGKD/0X+On3TuXq+976NYC7iQYQcyrhVSLfk0VDAWPEHtI0wwHECSYeSDsh47NIKj5ASGe+4Eh
 FAcLseeGYP04Ask1uk6Lk7o08qO6alWakrkJbgdrnZB2WENYP0549ez3oSCYaGPT3UyUjpstBaH
 ELYWIrmkD929RZ4nOB9AegQqmNMTyqiqVGQr9iuB5mW9HBMAMyHYh++Su8/xxOzY3utwyO0+ZkA
 PvgDsXPgekM8Fij4W7QzLkeHBqN/cv51gkql7HAP/uBcviRzrXL7j3eyBxdm6TQgNuhJC70m2uy
 p3xUOxRi3j0c0gKAIKD1cTkraF8o0fp00oUkdNOWV3hwX5/1XjrpOptpEL5TQkMUKj2z/zzlgt1
 X9vq9+bgUPMzf9pwlldJRb5Z97d5C0Ih3mb75b6Uzy60H+M20TFlo0DngvpADJzcXA2GUfiUtoo
 mjJKhmwB4JqZJXy08sHL0Coe+Ndx3ca/HzTSkupQFmlK627puzmqPcjUa/z9+cKS7auoDL341Rp
 Ym5OLcVlFcvb2c6OgknxL1I2oazk6njbkqkocGjpurnlWO34CM3GHvtr4Lk8MpIxgiS2l+WMkEE
 cR80w527Pu6BlMuZYo//DoPT8qDuP1QHGhGO9hvW1isnVoGi7B2S8+J1Qs6yo3AiAwLKR+BYSu2
 WBUbKK/2pjHzeBg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: Apa91uBT6VvZYVUQP4dDGLSuVjrjKtp1
X-Proofpoint-ORIG-GUID: Apa91uBT6VvZYVUQP4dDGLSuVjrjKtp1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX8jkkASIqPbp5
 5mlo0RJddk84JE/MJBN6pe7iUpaYmYOVMPUJZyh783IPf0EEXrgafbAdB0OXS3u0axApoLiSnqA
 EnOU8dG4d0Ypo8KHPED7ISP1pz7BLMs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXw8oVgvp0cjAo
 9Bb5BR0hv/rJgK2im02EKpC8Go7YlPnoQjlBuyQGJMXscqOqELykKQPi7BcTNIvaH2zZ2CSaFz6
 mYE0OFSN3MA2SOIEGwl7kmKDzlpBZGfO4+yGhMWez7dh8xlGIWBMCb9pSlGBlQuVshsl96rDc/e
 GQWlGNtWOMVC8/9hq/fk0lQH2aqa/6p3TJtJxP2TU75v3LPb8vYLzAKzw3PqxEcXFDn/bD1Vc8b
 V6EIX2ey24qQO1RKc8WJ6IILD6VtbqQNvIZSAYgeKP+41FQNIeDHscfBObn8FZYeo2xfwUiw9qc
 MRdHtvTMcXNQ9FlWOKl+UUQlnOol0MgBqgZH7Rh1w60mi5ZX6UJs2lTw779X0EDNTBgFAHJMqGO
 uA0nnDfG91K63SpdAka7FZCjrDSvqJM6EZBE09j1AoSMdA4g5JMgTUMu+8iYoxI8CPkW4yBlBru
 x/KFcIDbax9S150gB0A==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ac58e cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=EZk6o64K8Jy0OVsj7LkA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

A hibernation image is restored after a power cycle, by a kernel that
may or may not have used the GPU. The restored kernel then resumes the
GMU as if nothing happened: it requests a wakeup from an RSC that was
never put to sleep, and relies on the secure init, the RSCC/PDC
sequences, the ACD state in the AOSS, the zap shader and the SMMU PRR
configuration still being there. The first GPU job then hangs.

The first patch programs the GPU PRR configuration again whenever the
SMMU is reset. The second one sets the GMU up again on restore. Since
the restore callbacks also run when hibernation is aborted, without a
power cycle, it decides on the RSC from its state in the hardware, and
only redoes what is harmless to redo otherwise.

Tested on the Glymur CRD (A8xx): hibernation with a power cycle,
chained hibernation, and hibernation aborted with pm_test=devices. The
GPU renders with vkcube after each of them, with no RSC, OOB or
hangcheck errors. The RSCC/PDC programming and the zap shader paths
are not exercised there, as the AOP sets the RSC up on A8xx and the
Glymur CRD does not use a zap shader.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Changes in v2:
- Add a patch programming the GPU PRR configuration again after an SMMU
  reset (Akhil).
- Skip GPUs with a GMU wrapper and drop the a6xx_gpu_power_cycled()
  wrapper (Akhil).
- Decide whether the RSC needs a wakeup from its state in the hardware,
  as the restore callbacks also run for an aborted hibernation, without a
  power cycle (sashiko).
- Program the RSCC/PDC sequences again on A6xx/A7xx and send the ACD state
  to the AOSS again (sashiko).
- Keep the zap shader state per GPU and load the zap shader again after
  a restore (Akhil, sashiko).
- Drop the RFC prefix.
- Link to v1: https://patch.msgid.link/20261103-b4-drm-msm-a6xx-rsc-restore-hibernation-v1-1-3250fd8eefb6@oss.qualcomm.com

---
Abel Vesa (2):
      iommu/arm-smmu-qcom: Program the GPU PRR again after a reset
      drm/msm/a6xx: Set the GMU up again when restoring from hibernation

 drivers/gpu/drm/msm/adreno/a6xx_gmu.c      | 167 ++++++++++++++++++++++-------
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h      |   5 +
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c      |  23 +++-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h      |   5 +
 drivers/gpu/drm/msm/adreno/adreno_device.c |  22 +++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h    |   2 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c |  93 +++++++++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |   3 +
 8 files changed, 249 insertions(+), 71 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261023-b4-drm-msm-a6xx-rsc-restore-hibernation-912730e2de2d

Best regards,
-- 

Abel

