Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336547;
	b=SzJml5BXrCVMpIyXb9Bi0DxBlKh+wV8loZWqdZP6/Bc5V12yl+NTF1n5+bMVxduh5mgw
	 YWLYx7tIoCZ1JZCLPuzja98QCkpjj1uJluRgrLu9Ovupsu6w4yMOs5AJTu76K7x7I73DO
	 RLGweuMfytsq4qBYenkyFnSD3AShKomHKzWkcWYBBJHZ5kaVcjaKzrEW4FrzR8xX9Ar4T
	 UDSqkowe9MrBHwePUcl6X77p0eDbKtpXvlaVS9unHeaMgY3uGBeLRhcq7T4yKeIsy5zr1
	 Q2cbjBYRaHCsGlhtCN6QMalEPV62n/5antN9AuL2uFM9gcJJMMJoNQYZf5WLIDxh+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r7/0nz2ZrG4ZwkP3I0S4cLYVnFCY5mSjeFFX/vh+Azg=;
	b=Rl3aFdeGtev77q5g5dxSOkpTuuBuhLLW2lYB38ZvPUkKCdKZ8YL/ukcYqMcGb9ffc6xJ
	 5eiNs4VUuUT21ENl+5nz3MasCv0XQqa04XQ/xAADXQ0sB0EfSwSzXRg8U26iSV8p3WNJV
	 5d6HhX+7B7uXu65Ypi9P/bsVME5hTA3/goXHABd6hcyqH0StrL2+Z5Luuq4en41enkauu
	 DZNwCeHQbWYDuBfhUzlAZv+jYbA5LVeowd3X8mT/7sSC72nMT3XyvGJxRExXhyzdk7ORk
	 BxX7CQ0nKULurX51f0UxgkTecbmxypgl78O38ff0LczluK1tqfvdMmILW/orFIIPn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RvhRjeI0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIQUM8i9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC005606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC005606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RvhRjeI0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIQUM8i9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xGiA3215680
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=r7/0nz2ZrG4ZwkP3I0S4cL
	YVnFCY5mSjeFFX/vh+Azg=; b=RvhRjeI01dpXIliwNGbm2x2+IPCfMFT23elE6N
	57Gt0i8NXr/4Iejar9qOoiTpTmpXAqxYJH80JrawRS58Y4mAkyIImNwtTmphLuU8
	Jft1DUUqYzztwL+jjncLQ2ePq5hm0p3IiYctKFo5jq+E0tZb73yjjLKbQ2ibO/2U
	uCZRaeDZDNDHZ/HbWtV38KeBK8Zu4Amal0gscehInfuozc97akyOVi9+ZJlzbqdC
	RyMDk+Fcs6sOHFzHsiE57hVswypa3foZiLLc5D+gyYErDJQO2zfLd1JxSvz1r8Id
	hUZK4ojaQd8djJPVRGFnXXiDuiWW3AXGzjRNetGC3EJThTfA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gu8g1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:04 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so692856a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336543; x=1797941343; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r7/0nz2ZrG4ZwkP3I0S4cLYVnFCY5mSjeFFX/vh+Azg=;
        b=SIQUM8i9vc8whydF9CBXj0Cqj05HdHuOUB4cfeBfD+ZgSeejGIqR3TaypPV4CRLJVZ
         KKUMt7DhBzZk4u2B4XCeW7tcGNTCpNi+AdjdknyDH/2PbcRr3rWy5o1gFM69oPoeZcBq
         hWk+srIOMyKjJ28FHY6z7BYPElJtfpfOSrFBFggu6gjN1e45HF14vWjMhiYNCwlnv0LH
         VUgXcXZzJNpqgJnJ9P9g4K0hCEgDZLYuI8RDr5oRPHuKnPV0eoUubP0G1AbABroKPPT7
         F0P6E7CEctkEyco8yBZ4pqtph8+RkfZaFuxoYqZDXeJDT06Zi7/x8tktYXEUgaF+ckVg
         WP5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336543; x=1797941343;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r7/0nz2ZrG4ZwkP3I0S4cLYVnFCY5mSjeFFX/vh+Azg=;
        b=yr3KuUd4bpI+ZQ3wXv3ybfwrOISpSh5ZKPAsKClDX1UByHIQU8UGwAZmYYhiQ+S32S
         Dv9wbwF8zKkVG3X9r0mDRFYWjGRl8CyH40Vs7alfnQEGO2zCbIeGBbDPIgXS50cqz7N0
         S0Y6kL7DPdvxV3Dwcqs9WzCSjAfjMW7tL+CA16yHzSOJSG3hdAh5Ak3Va0ct25g2eb1z
         R9LiorDUIYmTaaIoNQPAvetWntISrgt0OPH1OgitK4ROxbv5SG7BDASm4aILR3lpIjhx
         bNupnc71jSywNr3mYHIqXul/dQkvceit+EBJeQU5kkBeAXpjbp+7GczDkSTb1UQc4HJd
         064w==
X-Gm-Message-State: AB4q+uFxScGKFxWsbv74mHlvDVi5zRE2QG5eQdHQ+0H9/KtF2ZMbt8vq
	xPSabUAzjYmhQGtGrLHBustS2ly+DhRvzzdHQprUe4oXuCmw5U9HvQ0UcgE9GwrgFFicRm+iEPW
	Qd8a1NVbMQjWiwbCF32GMpN/l6sjLlrXCiYsgJQ1dNWDAyBkPccsfWO19l5Gc0Ofo9gfx
X-Gm-Gg: AZFdTZfoYIH2bjIZ9HFzOHc9jdTAS5tXrQ6xxnpdOkPnnkbCKiibR7kAkiaqHJrnFOx
	Y0tJvrjl1p0Uj8LnLVAwdPJiW02S1yTy0VHfSwpylIBhB8Sf4ce+sekoNGSkESpwEMIRcn9IYvz
	CFug5xnAv9tWR2+ORGpg6+33Sk9NdSIZI+wONxTy3h1uUv6bGwnXI/yJBfWv0s2YYMqzxUNLMyQ
	YLKWWTt0mou37pjtrQsuYiZjBVUNn3Q99D9ZFvVi2kuhf0GER7+xMpazrpmEyeCWdyZtDIjs7Ga
	DUUPPxZ6BMSHEam+iTZqjkVUUu6wLvNDeja2ludeAsICqleI9Mjn5+v7+W++uhLG1om74+uWXaH
	8KSnuIEi08wYRzM80mWAcJV+f1dmsIIlD3+85vIfwPAQDfMw+2V3YXaZnlW8wP4m+lrOnOjSdKr
	FOovI=
X-Received: by 2002:a17:90b:4b84:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b931b15ea8mr1777283a91.34.1797336543437;
        Tue, 15 Dec 2026 04:09:03 -0800 (PST)
X-Received: by 2002:a17:90b:4b84:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b931b15ea8mr1777244a91.34.1797336542886;
        Tue, 15 Dec 2026 04:09:02 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:02 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH 0/9] Add CAMSS and S5KJN5 Sensor DT support for Qualcomm
 Hawi and Maili
Date: Tue, 15 Dec 2026 17:38:47 +0530
Message-Id: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANAtIWsC/yWNywrCMBBFf6XM2oE8ShV/RbqYpFM7YFrNpCqU/
 rvBLs+Be+4GyllY4dpskPktKstcwZ4aiBPNd0YZKoMzrrPWeZzoI5hIHoKRkioORdFzZ0Pr7dm
 Qgzp9Zh7l+8/e+oMzv9ZaL4eEQMoYl5Sk1LdLiN5YN7o2Qr/vP9RLhaOWAAAA
X-Change-ID: 20261123-hawi-maili-camss-dts-3e61b43170a2
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=4145;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=zO9w8q4fC9yZaptLLQQuNdWGoTcWkWDm09y6AgZ4ISQ=;
 b=jdLieIGnrZN8gUCkG0kzBjS72bbMSzvcK9//bvxL1IiZlD988E95vkFZ8eEgtFGgvuMgu/lyP
 YYVmstnkf7eAQIblF0btsMb2Ddo74q48HswjlXXd3SLYcOTC+9JbLdO
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXziiMdLXmX/se
 /wLGMpscYtY1ylrUTvIKVkVnXKgjyzGc62hnaC8+0no++7S6tktHSjNkCbTAIoUSOo4r1wRqf1T
 McM8OqwraRpFsVOKvxLMlHrGStj49hk=
X-Proofpoint-ORIG-GUID: WrzjjOGlD5KXoc-5BZNNfOTBzFz7OXZG
X-Proofpoint-GUID: WrzjjOGlD5KXoc-5BZNNfOTBzFz7OXZG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXwUWRGLBgLVWT
 9bBmjyI+pWSU+JND9IQcUC4NzEabofvSRWXAeX3+kmyq6QV76iKnbwa2w3KGRFsaxcTqGZtUJfz
 wEFDUaaLbZpAhuitbTcxH5UqyUEwyTqfHKjZ5zvzD9YR8JfMEVHTUNU/4YUyXMUFiNI0cY9i8H4
 7eYZPJrtL/KB6TMG9SzV/zayXtWaIsJldCZVJLSfJB71PMhWwdjtOkOm+kMaqzN8XyhPgdx7S4y
 E0SjC0ApgCwFmF+PjaKrNTnSE03TyT/hJuUZYjL5vXStaWbfa1MN0K3Yl6NeaNhx4wC0HkT7wlo
 GdTmBWXyZdbvEUnRliYqchADyixjDr+L7zFU/BTKswWhFiAVprUDK+uSJghJgaKmYGJfJobx3sR
 aYbJegH70sGXZ93Ce0i1gnbFd+msqKR8bwU2fKL2ltZOQAZgTHTcxQrIZmwVm9Wi3Idb4yA0uwB
 IJ+AY3QZjkEEvU/OHwQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b212de0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ETi28isEjJcgAAb20b0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

This series adds camera device tree support for the Qualcomm Hawi
and Maili SoCs and enables the Samsung S5KJN5 rear camera sensor
on the Hawi and Maili MTP reference boards.

On Hawi MTP the sensor is wired through CCI, requiring three CCI
controller nodes to be added alongside the CAMSS and CSIPHY nodes.
On Maili MTP the sensor uses QUP I2C in its default configuration
and requires no additional rework.

Tested on Hawi MTP and Maili MTP using the S5KJN5 sensor with the
following pipeline setup:

- media-ctl --reset
- media-ctl -d /dev/media0 -V '"s5kjn5 0-0010":0[fmt:SGBRG10/4096x3072 field:none]'
- media-ctl -d /dev/media0 -V '"msm_csiphy2":0[fmt:SGBRG10/4096x3072]'
- media-ctl -d /dev/media0 -V '"msm_csid0":0[fmt:SGBRG10/4096x3072]'
- media-ctl -d /dev/media0 -V '"msm_vfe0_rdi0":0[fmt:SGBRG10/4096x3072]'
- media-ctl -d /dev/media0 -l '"msm_csiphy2":1->"msm_csid0":0[1]'
- media-ctl -d /dev/media0 -l '"msm_csid0":1->"msm_vfe0_rdi0":0[1]'
- yavta -B capture-mplane -c -I -n 5 -f SRGGB10P -s 4096x3072 -F /dev/video0

Also tested on Hawi and Maili using libcamera:
- cam -c 1 --capture=10 --file

Sanity checks:
- make -j32 W=1
- checkpatch.pl
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=i2c/qcom,i2c-cci.yaml dt_binding_check
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=media/i2c/samsung,s5kjn5.yaml dt_binding_check
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=media/qcom,hawi-camss.yaml dt_binding_check
- make CHECK_DTBS=y W=1 qcom/maili-mtp.dtb
- make CHECK_DTBS=1 W=1 qcom/hawi-mtp.dtb
- make CHECK_DTBS=y W=1 dtbs

Currently Depends-on: I2C/PHY/CAMSS Bindings
- I2C/PHY bindings: https://lore.kernel.org/all/20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com/
  Status: Waiting for maintainer pickup
- CAMSS bindings: https://lore.kernel.org/all/20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com/
  Status: In review

---
Changes in v1:
- Rebased on next-20261214 [Resolved conflicts]
- Not an RFC anymore.
- Split the DTS and defconfig changes into this separate series after
  sorting out the multiple binding and DT dependencies. This series correspond
  to patches 7-14 from the RFC series.
- Patches 1 and 6: Rebased on the latest I2C/PHY and CAMSS bindings,
  added top-level CAMSS nodes, introduced Hawi-specific CSIPHY settings
  because the Kaanapali settings are not compatible with Hawi, and used
  Hawi as the CSIPHY fallback for Maili.
- Patch 2: Sorted CCI pinctrl entries by pin index and replaced
  `bias-pull-up` with `bias-disable` where applicable.
- Patches 3 and 7: Sorted MCLK pinctrl entries by pin index and
  increased drive strength from 2 mA to 6 mA .
- Patches 4 and 8: Dropped `clock-lanes`, as suggested by Bryan.
- Link to RFC: https://lore.kernel.org/r/20260923-hawi-maili-camss-v1-0-cbbb42e534ef@oss.qualcomm.com

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

---
Hangxiang Ma (4):
      arm64: dts: qcom: hawi: Add CAMSS and CSIPHY nodes for Hawi
      arm64: dts: qcom: hawi: Add CCI definitions for Hawi
      arm64: dts: qcom: hawi: Add camera MCLK pinctrl for Hawi
      arm64: dts: qcom: hawi-mtp: Enable camera subsystem for Hawi MTP

Nihal Kumar Gupta (4):
      arm64: dts: qcom: maili: Add CAMSS and CSIPHY nodes for Maili
      arm64: dts: qcom: maili: Add camera MCLK pinctrl for Maili
      arm64: dts: qcom: maili-mtp: Enable S5KJN5 camera for Maili MTP
      arm64: defconfig: Enable S5KJN5 camera sensor for Qualcomm boards

Taniya Das (1):
      arm64: dts: qcom: maili: Add support for cambistmclkcc and camcc

 arch/arm64/boot/dts/qcom/hawi-mtp.dts  |  73 ++++
 arch/arm64/boot/dts/qcom/hawi.dtsi     | 649 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/maili-mtp.dts |  74 ++++
 arch/arm64/boot/dts/qcom/maili.dtsi    | 445 +++++++++++++++++++++-
 arch/arm64/configs/defconfig           |   1 +
 5 files changed, 1241 insertions(+), 1 deletion(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261123-hawi-maili-camss-dts-3e61b43170a2

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

