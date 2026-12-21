Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844451;
	b=0xo2Qtz++QlF5T0uUwm62jKU+9s66HSlLLfkyDRmH1YrGBWjWnIgL6WaBJqdwoPsjDdI
	 FIgQm91iGVgUVG/ck4FC3Io7wX4SkYMlSpx6HHsBoU4uErSvnh5Txak2fyaNNCSsbvvf+
	 IPKFG89eZ0MxCfFFio7ibxuLECzMtNpKaKn3HieCF5TsR5p3W9BLNO+sFQ7kdpOf+cKi4
	 zcmBqdY67i/jniIuYYE9P1mc4+kEGRAr1br+Gq96Rb+OTDLdDoHbPdk8bJS4gbvIzCz/k
	 68NVu0UpzgIM+mSg576k5tXdtQD6SxaRKabcit/ScQtD/+c7H1cY+DwEFeEpGD1cTbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Change-ID:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K5SVYt9lrt5slVRuWL/YgVyKlBMXJwCPvo5FouOjtaU=;
	b=pXvKnMTAqyoxBN5tSGKpDUed2aFqA57t/U4CcpixNf0Ik7LQbqBvGmU9aT3b4PssJ88R
	 GhMKTk31SmZc1QDEx3btkVR3yPVGNAL/O4fKvubXi2WTpvEi8cy8yfy4StgxiN0iALJnk
	 VEN5dtExvJu9i3n54LZ9E2PPaYdXIxoto/sIGhC98rJ0vDP7ZZQNzp8jfTcW4MN5ZruCE
	 FU7eH6exN8uzZQCBY5n/WqlsYsLF3mzTYaWdhZLgiNylacIbVceGVUOl3htWH/P+FvRWd
	 3jZOkKk15DNaN2l0kH/eEhJ4llb3aBfmfcO3YlJwW7DSOmfHaKWGAW05+bGv9ds7Fog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMa9aBhu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MnkNGv6X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0221606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0221606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMa9aBhu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MnkNGv6X
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pG0m3785008
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=K5SVYt9lrt5slVRuWL/YgV
	yKlBMXJwCPvo5FouOjtaU=; b=cMa9aBhusNk8IOPHjnqeOgr740G/4MEyXjrnPJ
	VRaGeFD6w3WIOe2dcvqIP8zKZ1l+c27P7jy/ecM6rQ/ChZW6d+1HazY9SwLvbMcV
	DV2IUmHdWT/z/6VxWLblnWu7Tsc+Iw8xX2mWh/FFr+kk3CZgyJlQQBkV3UX8jh3Y
	zkgUtH4Cx9qeBv323SBZiEoolEzDeCMSAPUvn/6m802Rw0undkIoFyd4OMX+Btng
	+U7/q7/1BmVYaDbMWYfhVNgZyD7A4OMwCQ/7g/E0hVbXcoXgr7DbGDjuIvQLKzTJ
	7truidQ26Q8ZkEujD3xzGj1K3+ikn/4Oy1Yu4NdmVM2GdrYA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aghqb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:09 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso3349196a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844449; x=1798449249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K5SVYt9lrt5slVRuWL/YgVyKlBMXJwCPvo5FouOjtaU=;
        b=MnkNGv6XV+yibhkEkL7zvAcp2ui4Yke8H3affOiicJ4mzO4WXxnmG4nnuP5iNZje4i
         g7LpRphi2Z8wgFPz6Xyp8WbZWu0X7yd1gjIPiaYUbUQnbC6xrYa8ukVWE3pgIP2BV1oL
         Th9nFtegR7P/RHv0Iv/qnmGoUpnwSt6KNj7fOFFmz9f6ghNxeaM1U22S44ofMZscOFeJ
         ZzB6r3F23Ls4QJgkiYrFbfmxHoGbzTHvaz/XKYAS0NCEBJO65LoqVopumksyzDDRe00m
         G9m/GGMoIxn3+MXOs0Ffg+saDx07J+aL9++jJ9wp9VE8c3t0RLOdnjgrrdgFD6xmmWto
         3HRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844449; x=1798449249;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K5SVYt9lrt5slVRuWL/YgVyKlBMXJwCPvo5FouOjtaU=;
        b=1mz6Z8PMgN8upGDTi/gpk2/kKug3AiY/1+whpGhO92RXx0GXd4vz3oXX0775RVPgXL
         Kudqt6DSWhQfAMw4/3Aj/b7avwvmSuwdywvItOyXiFvYPhIXGtdVv+2fTjUl8sc404pP
         zwyIY4LHVBjBMHZQhkkbSPOzsoB1NePUBMHaJ3oMr/Q35t5uFV6ygVigBIcjohKFV7Dj
         2HdkPfwbbwycOUdiLlHT6HkyfUscjVOAswD2hOHScFykxYk5/pc5Iq3XlUdwZbqiNNft
         fgJGx8DcTLe9D8gy4WBaks7Y3f1ZvzSYyhQyOvdfq9sy2JxMi2PmD575xjBiCgWcjdYv
         gINA==
X-Gm-Message-State: AB4q+uESpX6fjwnBf22McD9meBBQQi+nkgGnRdlMbOBJtLr3XJNeWfym
	2EOBmHakXKdxAWmdkvAkZafPkcnzxGhUtEwkyeUcgEp5EBCqK4PjKTNTtc3r9hat9Q6qdT49gu+
	8S1Sz2E5u4VMCd5eE1KWtAqTWAw0CRlfiMHN1hyWKnpiykx7s+A4LV6OYgt8hd/k9FmTf
X-Gm-Gg: AZFdTZeAgReOwqRH8hxMmmgyn3VCdwYHfOIGkCiTyQopbPGzQOcewf2R+twqwaDsUA5
	wGHqv+cypAP5Obs9DcMX0L03oei+UyyvdumES9RAQI8TCY1IBo9Ihx718Q63Zb/+pD9f22n9GZh
	OIGIbDT20yzXmQJNnORPXyugXjLTScXIRmHHigOfdjNDgns+extkqSj3h2QCIXMJatlI6xb64dT
	VtpBSPp9ZtBElLYcn9JcMUtbtEHwTXFCO/elerggbgfb9ZYxviBzXRtLGW+L5HNtXhRhnDMAESy
	rGYwDDdHnPR5iKG1POMD7BuEQ7d3zU2ZzTYpKaiNzitjkTmOgiUAmuwH8eWacc+S/pdRBjvHIIA
	h6LMrvdI2vj0OJKhBGP/pFVd4dHyJfp9FNzv4+vHeyt6kqXMq/MHu4ZaQLcC1n/G6A2AaoELg9f
	VNqY7C0AjHOXpbTa2XZkpXealvuRs8ulnw+dX4
X-Received: by 2002:a17:90b:2782:b0:3b9:7d35:41fc with SMTP id 98e67ed59e1d1-3b9b69654abmr4611689a91.48.1797844448500;
        Mon, 21 Dec 2026 01:14:08 -0800 (PST)
X-Received: by 2002:a17:90b:2782:b0:3b9:7d35:41fc with SMTP id 98e67ed59e1d1-3b9b69654abmr4611661a91.48.1797844447863;
        Mon, 21 Dec 2026 01:14:07 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:07 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com
Subject: [PATCH v3 0/9] drm/msm: fix unbind/rebind of the msm_dpu
Date: Mon, 21 Dec 2026 17:11:28 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261126-dpu_unbind_rebind_display-db9931c173dc
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX5di96MluysPL
 CBigrI2SKGxw6kqPX+6h/z/uYJrpa4x7vIsXHcShx9ugvO1otv+VfJa97K0YsZINT3tEDSn5pft
 zPl4RSTaGX4rVwmYyRoXVrMl3uxpNdo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX25e3edHbJJok
 ecgTNlY2Tc2txeB5hqK5BEXXI/+8Z6oVazJ6nLL5PF0WC3U4OES02N9+Qad36riSXUuG+A6Qakf
 s9EzpX90LngjDk3q5Yub/evMwFg5TKMZivEwaNgz8PQBc1B9aNbHQtVpg678vlWKken1/Amzl4+
 4UpYs3SURbw9zsb9G1rgOml15iawrv1QXqUG639UN9vlvdE9cR5quZDvoIBcmWY2nilJ7gR1VG4
 /sCV9vgwehcq+AaLKrxzqWwakF76dEtdwfiRnDm00EqDIzSlmXzndn+hL3y7Nw2ucaVtVN9OlFA
 DAXaLDH74qBqxw2nGpTz7wWpE2ljxSz0oVuIp2T7wafjB9W7bOBblkQvAqPwnl5TOLujcuUOY1Z
 xQmX2+nKb9Uf0yolsSJKwIq4f62/LEYi0sLKl2YYn4Kq+54fqe2u6Nh+qFvp8GMr1teigdKB5YZ
 ZZvfxnjYH1O3nyQNB1A==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28ede1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vReOrW7uIWGxiYuaIQAA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: WT3k7BjbgJwM1mblshD7Y-q65nKm3cI7
X-Proofpoint-ORIG-GUID: WT3k7BjbgJwM1mblshD7Y-q65nKm3cI7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

Unbinding the msm_dpu component master and binding it again fails in
several places on X1E80100. With the GPU firmware installed:

  echo ae01000.display-controller > /sys/bus/platform/drivers/msm_dpu/unbind
  echo ae01000.display-controller > /sys/bus/platform/drivers/msm_dpu/bind

By where the failure shows up:

 - unbind: the SQE and shadow BOs are freed while still vmapped
   (patches 3-4)
 - bind: the eDP panel was freed on unbind (patch 1), and the GPU fails
   to bind because leaked BOs keep its VM and SMMU context bank alive
   (patches 6-7, patch 5 prepares for patch 6)
 - first GPU power-up after bind: the GMU is warm booted without its
   firmware (patch 8), and the PDC left asleep by the previous GPU
   instance is never woken up (patch 9)

Patch 2 builds on patch 1 and patches 6-7 on patch 5, the others can be
applied on their own.

Changes in v3:
- Rebased on next-20261218.
- Patch 1: also fix rmmod msm. Let devres free the AUX structure and its
  mutex instead of msm_dp_aux_put(), and stop clearing drvdata in
  .remove, both are still used when devres removes the panel.
- New patch 2: let devres free the audio structure.
- Split v2 patch 4 into patches 6 (pwrup_reglist_bo) and 7 (preemption
  buffers).
- New patch 5: free everything a6xx_ucode_load() allocated when it or
  anything after it in adreno_load_gpu() fails, through a new
  ucode_unload hook, so that patch 6 frees pwrup_reglist_bo there
  instead of only allocating it once.
- Patch 8: also clear GMU_GENERAL_7 on legacy a6xx and skip the GMU
  wrapper and RGMU.
- Picked up Konrad's Reviewed-by on patch 9.
- Link to v2: https://lore.kernel.org/r/20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com

Tested on hamoa-iot-evk.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
Yuanjie Yang (9):
      drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
      drm/msm/dp: free the audio structure with devres only
      drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
      drm/msm/a6xx: drop the shadow BO vmap on destroy
      drm/msm/a6xx: free the ucode BOs when loading the GPU fails
      drm/msm/a6xx: don't leak pwrup_reglist_bo
      drm/msm/a6xx: free the preemption buffers on destroy
      drm/msm/a6xx: clear the GMU TCM retention on destroy
      drm/msm/a6xx: wake up a PDC left asleep by a previous GPU instance

 drivers/gpu/drm/msm/adreno/a6xx_gmu.c      |  51 +++++++++++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c      | 110 ++++++++++++++++++-----------
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c  |   9 ++-
 drivers/gpu/drm/msm/adreno/adreno_device.c |   2 +
 drivers/gpu/drm/msm/dp/dp_audio.c          |  12 ----
 drivers/gpu/drm/msm/dp/dp_audio.h          |   9 ---
 drivers/gpu/drm/msm/dp/dp_aux.c            |  20 ++----
 drivers/gpu/drm/msm/dp/dp_aux.h            |   1 -
 drivers/gpu/drm/msm/dp/dp_display.c        |  41 +++--------
 drivers/gpu/drm/msm/msm_gpu.h              |   2 +
 10 files changed, 141 insertions(+), 116 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261126-dpu_unbind_rebind_display-db9931c173dc

Best regards,
--  
Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
