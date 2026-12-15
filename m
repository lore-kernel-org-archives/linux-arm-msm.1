Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322879;
	b=Pv0lKqPjgoqopYegtPfLEz/dvZeBXeKvdmY7YsTh264zZFrBrJ55+Y4M3bExJBazz1J/
	 QKHUWgeuv7NVSsMbqV2L2a+hjEnNczK5W0P5YpFyXzmKi5rNIlJcU2m2dTs6/7D+zBphV
	 wMOmCX3TT875pZeWkLbZDPjzXJ/kx5Fs6O7+cHKWoEuOkjy5uPgkLgDufeLra/yMKSc9J
	 EwKaWaOs6Vi4Q2wXBwLOs6a3TwgjszlsQFuXIyl0ekTsfQWt9LgA1rqE6e3RebvL/LVkJ
	 v0yxhyI5XDz5gzOOwO4Jsxz+1veOLvXYT69rVcpv+4SaUQkYtWYmf/M6V++MjN3szvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:X-Change-ID:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m3FtZtRgh5X7fG9XE6Tj8LLg9EYzlbDXppMVaTXRsXs=;
	b=tEvKr8hucLtnZyzgW3P4GlNYqSvj6FoRv3AjeQZ9wqFqdQaGAKLes8jA0Y8+Csr/lcsa
	 vk80XiYV7Z3QAtfkMFENwyVmkUTpNwtYHW/zoXwuXo1zz4jPXH5UM5s7I6GnQOCuOmuUa
	 dO8Pqs1ub0IC3Waf768J+c8VHxqaROR/Tx3P+B3eTyl0A/S67HDwpFUzUt4tDNfTAQBWh
	 XH6u2YC5BTQXYzLKvKQrt/FbEkr2bNTKH/LxeWoP8YfZGmDtoHlurGPsPL15m75FxphYa
	 ngSFLcW50ilkR8/nmcZRjcs6KJ7lLEhFXtjxFrz5pte8mo/HzZHM8i6G0bRPHZdlL2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARD+tatY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DHsdIOu9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9238F606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9238F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARD+tatY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DHsdIOu9
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4twUS1465490
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=m3FtZtRgh5X7fG9XE6Tj8L
	Lg9EYzlbDXppMVaTXRsXs=; b=ARD+tatYpaqroX0hteF+j/8zee6yAqu77+hDr8
	s1EcUw2Irwj2xgLHDQMs9t1ZplpRuemRKayWQSai4oBVf/2uaHmBP6WYMjvGJ1Gw
	GgNk8W3y59WysXyq67Ark7TsyE6E6SERxJDt+qYMVPwZ6t4u9fwCWB3ydL9f1HSs
	dK3GLvXfF356bQTyMlg8YVGmdu5yOxX87FWkA5U7IAMCz0G2dfzEKyknPgcgg/37
	6i8zx+q3t21MqjbVxP6KeDvuffTaWs4hZ8sSk3bBBKOJwRLOwRMZkoYh6dRDCvyV
	tGByl9BGbVoukRosDnBbK2YkEV9HDmd8FwZz32cZ8QtLoBag==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40r0b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:17 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5ffcf15feso349292c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322877; x=1797927677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m3FtZtRgh5X7fG9XE6Tj8LLg9EYzlbDXppMVaTXRsXs=;
        b=DHsdIOu9f7CHh0A3M7fGRLBC8bvudAHN5t97UGraY99x9UEBuYn8lK3PqdSt+xMH7e
         YDXHWfaDbWfuzsRPsS8I0rMd+Y2cjfASZQ2CWHMF1Rs0DEwZIQSMjtf5vq4vLwjbvyqK
         fId2t8WQwhNtG0sHWKOvAq+KDcB47o0tpGHXL6QXGyWjAe+Cjz2ySyUEQJfKBLyCedAG
         qG1ySAB0Rk2t6vIkXzz7i1jh5USl1koBfkK94d2wjVMddyYJMgqMkq3H2gLgNDHLn6r0
         UkbZrVrPbajz7tZ/dd3loeStJdiS3yVhAxAyaWCaWRjmb82NlhZN6Uo2XpLfRMTybrYg
         E36Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322877; x=1797927677;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m3FtZtRgh5X7fG9XE6Tj8LLg9EYzlbDXppMVaTXRsXs=;
        b=TP1RRmwThQY71Aj1Nkd2/1axFw80zxdI1gXKEDi5l8yrP1B+/37esoH+JOdh3mdpH6
         oSOWG3ThKM5+j16dQHAYNBSWnJ9n08+Xp2oPrQnzwt5nPqKWcdQduYjaWSOIfWXNBJ0V
         Zj+68JH2V8+VwSDEyQmAgrqH4rN/pfTDLbzB+BpQBSGoP7CIzBy9LSxrIYaCjAIE1iqW
         L09VQKVW0r1YleI9k75o4bv9qQtadAY2kThVeP9PbRThTADrtOATmbO3t2ODcqSR6jVM
         RuZMr0w6UkjcrgvzdqDTKzTprRJCVEzRjhpE/mO/sGHCP9y7c8AObq7E5yU1274/LlDQ
         GKnQ==
X-Gm-Message-State: APuU4Z/PHUVFQp8y3F5ogYF1Go5e5ET/mbw4ldMo0vzgkPEur5Zaozcj
	TbFU2I+QxgSCdPyi8HqAGxuuKTV4fBKS/AX0BSoBDoAkKAuWzTfdH5PCwTOQ9eTlAs7Pf7eT6yT
	MvEkoe5qvXAhoH34dHNHNNq4aLVQ92Rs82nDImwTFBIn1GSY5jK/m2ym9tx/snXqDQV5g
X-Gm-Gg: AZFdTZfGCf7EihThY+ZbMLK7rT5dVAqyX9dXANa4nLgplB2BZ3dYwSIQ6m07wrHxQcm
	HdhGss85auXngYL/EOOsj5PuHHDZ6DmqY8+4QNYpPUq4LimrNmdWVGMXPQ6hPF1emwa50foaYeX
	A4V0XWWTVqipHKy6+WqrowCK4Fdp1DhbPyzhiPsMtiUA9RvKGcRJKR6nBZXgIAYn9Rhp3pTJpcc
	cMEQqUeASwNQb9WlYkgFX3veoOU1/1ExQRhFRyYX/wQ4eWQ7Gcfd/mS3EEft7OHRCvZTmwFaD3f
	THx2fYV/l8BfNHK98SqwIK6hyVPhxOnmE4AthwQh7S7SHfP3zmY6gKlehAe+KKTmLq6/HV8Myic
	wMtrVnRoOxHVNDPoT0C8qBzdi8vc+rQ0WiMxeQhEZCStuelzDrrOQV5ZVV0Tk6hWmjvrB/BLga3
	/43VLiTliyPDw2MtGzaV3nyDxMtKiQiZZQGjdX
X-Received: by 2002:a05:7022:b150:20b0:1b7:7637:2543 with SMTP id a92af1059eb24-1b783b09faamr1189659c88.4.1797322876845;
        Tue, 15 Dec 2026 00:21:16 -0800 (PST)
X-Received: by 2002:a05:7022:b150:20b0:1b7:7637:2543 with SMTP id a92af1059eb24-1b783b09faamr1189612c88.4.1797322875426;
        Tue, 15 Dec 2026 00:21:15 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:15 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com
Subject: [PATCH v2 0/6] drm/msm: fix unbind/rebind of the msm_dpu
Date: Tue, 15 Dec 2026 16:19:10 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20f87d cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GvyuMhU3AqOSV7zgq-4A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: hfc6vebGfmwrpZIYSss_hYnX7APO_omN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX64buNdb5j1CG
 7r4J1aDGbA5831UyDxaXf2QEw0Pyj9UZ2mUiY6nv17zHmfcYqDkmHdGy8LwftB+6BSEGegux9ah
 icoXhLc6oVI69DwKtZnsrnLssQtexRqQWxkcW4VopvMBoCUrJ8PbIYS4vIO2uQ35hgtkBsHwCXB
 gN4I4Nl9Y74eW1lMfnHtfFGKobUnp9u5drGaCrq+BZVXVRWkdh0b/cQMbTCJYoZUMde40UnM38z
 nnKrKM1Wsqf4SYk83SB2ikCKUUpK2PMeQupr55AN1gtsCXJOVWfiIful45sIImbHVMJ29/svGd6
 MFI7w8+K/grQZbdmwZt+iUHGfolm8gfLAr1QQ+Kl92q7rjMRnjBwFmHYsgVmRWCRV28VwWzYhDz
 wmPUvCYgMf/hKprLFK0UI9oiFKGpapuTI2BV01cIHixfj+Z+dR6VH3LBioeTv8WYRF9BbT0vBHI
 roKINnbomaFaneIM5YA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX1ipwQ1usk49/
 kuVixPqXJ+GbxQNrYnXg7MNyntjdNWTqpEGS90GjGYaktfRcL9j+awK+KWHqk0dPcuKxFKc6/HW
 /JpO0dgc112xqJAJtyUy6tPm0TM8L+c=
X-Proofpoint-GUID: hfc6vebGfmwrpZIYSss_hYnX7APO_omN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

Unbinding the msm_dpu component master and binding it again fails in
several places on X1E80100. With the GPU firmware installed:

  echo ae01000.display-controller > /sys/bus/platform/drivers/msm_dpu/unbind
  echo ae01000.display-controller > /sys/bus/platform/drivers/msm_dpu/bind

By where the failure shows up:

 - unbind: the SQE and shadow BOs are freed while still vmapped
   (patches 2-3)
 - bind: the eDP panel was freed on unbind (patch 1), and the GPU fails
   to bind because leaked BOs keep its VM and SMMU context bank alive
   (patch 4)
 - first GPU power-up after bind: the GMU is warm booted without its
   firmware (patch 5), and the PDC left asleep by the previous GPU
   instance is never woken up (patch 6)

Each patch can be applied on its own.

Not covered here: removing the DP controller device (rmmod msm) still
crashes, as the devm AUX bus teardown from commit e2969ee30252 runs
after msm_dp_display_remove() has freed the AUX channel and cleared the
drvdata. With patch 1 this happens whenever an eDP panel is present.
This is independent of unbind/bind and will be fixed separately.

Changes in v2:
- Rebased on next-20261214.
- Dropped v1 patches 1 and 3, fixed upstream by 5d873089cc96 and
  c08e61684c8f/8b928c37949a.
- Dropped v1 patch 7, not needed after 0d5461dd40f0 ("drm/msm: Attach a
  driver to the GMU"), as suggested by Konrad.
- Patch 4: allocate pwrup_reglist_bo only once and stop the preemption
  timer on destroy (sashiko).
- Patch 5: clear CX_MISC_TCM_RET_CNTL on GMU destroy instead of tracking
  the firmware load.
- Patch 6: check GMU_STATUS_PDC_SLEEP instead of the firmware-loaded flag,
  so it no longer depends on patch 5.
- Picked up Konrad's Reviewed-by on patches 2 and 3.
- Link to v1: https://lore.kernel.org/r/20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com

Tested on hamoa-iot-evk and hamoa-advantech-som-5830

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
Yuanjie Yang (6):
      drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
      drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
      drm/msm/a6xx: drop the shadow BO vmap on destroy
      drm/msm/a6xx: free the preemption and pwrup_reglist buffers on destroy
      drm/msm/a6xx: clear the GMU TCM retention on destroy
      drm/msm/a6xx: wake up a PDC left asleep by a previous GPU instance

 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     | 38 +++++++++++++++++++++++++++----
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 33 ++++++++++++++++-----------
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 12 +++++++++-
 drivers/gpu/drm/msm/dp/dp_display.c       |  2 --
 4 files changed, 64 insertions(+), 21 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261126-dpu_unbind_rebind_display-db9931c173dc

Best regards,
--  
Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
