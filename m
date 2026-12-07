Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639755;
	b=l4adomKPzhiS8x4s4Iz2H7hdlm5nZPuFrwuchtfitT8jpXCx0cY8n/7XLzXEDOXZg8H9
	 EU3+amH3W/IpiKGX4MUbL47XCy6KP3hZiVPt+Gf16MaZ5lIGCPSljwJYXW+kA4x0ld5YW
	 SL8qIGgbug/SUfJVsRBUZFcuSoaulWAzJiLgEOPvi5nvubaV/J5dYcpjN52z6M409p7l/
	 b6y6cYAOeliOYcNhoZ6O9oaMGKYEINVK89u87y/1LSAoP8uz60irufxooQtDyrn+cIffY
	 TgP+AlTWChe23fIJesE4gyBSQyRnf4bdhN+Eo4Nx3kc8Gt0dNHE6lWNq201j34ZzHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ydYKII7MldxXY0ocYrM86oegU3wstOVIPP5laC6/2dU=;
	b=BqRGyn0Bmm+TsoYE5OZGinvawI0CwAXFrOBP/BLS4lWhNPWK4kgVAgyrzDs0zSAymw06
	 Xy79QwC4V83EmdzkiZQNB3HeUC86QfmGsQtP1LLCspzvR2pXWKijwOweln/AWxobPYCwK
	 RB4j08pUurLPbusoCOX9S7PNfj5rcjhXWncronagzHRmj+B+GhnaOJtH1E2LyG6AmOHoE
	 iwv2+WOI/CBzTsEZuvIt5aAP6LGG+mtp+9OaZF1LJVdLi8x2vgN/X1+26HPxaozxTeJxn
	 fkVDfDX16zGzBnTYFVvVQ11MIZJi8tXZRRAwRZHvVBCsnWgTp09CQCxZ/RL0HaQce2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ot3EuvSc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D/P6nFlS";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9840606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9840606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ot3EuvSc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D/P6nFlS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQCPa2828910
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:35:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ydYKII7MldxXY0ocYrM86o
	egU3wstOVIPP5laC6/2dU=; b=ot3EuvSc1Us2ubwoj7IyUqpoFptdqddL+hXExU
	X4zqH/8cDXIoJRUAO8EUlqfW47A859pjFH67I3N6VPVB0X7jkFykCoTRQNfhX4bH
	TA7ASAWhlfnxbnqfZXiqvKpgaAF/0xsodNHAe6uvQbSuPnX/LziHzeDdXHo0tMzR
	blcmFseK0bp18sVR+sTVtz/2xLx8lQCr1BkIfOlrzjjjXiTe1jRfFmlLAnY15/as
	rykbo8sySdlimK52X75YLpidvvJox0jrUBX1/Q4ZD5763mcTGxpo3OMP9A1SuZSt
	SF7qM8XBE1ij17lPF86S257MSy0ktyfNiQ6N3YZBsFMhJqtg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs70wf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:35:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso2942339a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639753; x=1797244553; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ydYKII7MldxXY0ocYrM86oegU3wstOVIPP5laC6/2dU=;
        b=D/P6nFlSvB4GecGglBdueAD/+pFzjcP4RmEehYX6G73blkzDDHNIcwcmWR97y0njLe
         HFCFTHl/gxl8xOfWLwNoB8gDF4011B4PpnJ4v1CpYEjRnL4KLngrTmnbgiqa9j3wuKLI
         cp9dByJ93oxdpDm76c9EShHJVQu/73cWufm4l5D5GQF3JakPTpcoTRCnYMn0EEtGoB4p
         K5uOc9KwodXN3hg2jSF3cChztLBkJHnubbLSlvZdZDwDauSrcc1EXNbAMOC7Cwc69u19
         24IESsN0F6W19CBRKUe8qJJ6wz37JoQe5ilxqVPuQBWHSWqWXlu/Ia81s3LzjighO3gZ
         9ODg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639753; x=1797244553;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ydYKII7MldxXY0ocYrM86oegU3wstOVIPP5laC6/2dU=;
        b=kkr6c7LJEQ6UFMkRPCSnybsnTDsQ3PJbObqYOB509WajanpH/6KDOQukrPkS1DRC5+
         I0VMfex9T7GazFoxstAk6cxIWRZgsUryziSTvKMd+dZ13qYmAPs9N5BcvdiM/fLzGjPG
         IItdgxxPvdEtBZiYhozbb6KdMN/gfCi6sNRzaYKv+D3S9ZyCr/QBsFAG7yI+y0sr9Mr/
         6p/sbq8DhrIVKqu8ZAHVBjMwRILo4E/BR3JLuCPYLnHgn3tuzTRAj+Z4znLokQ3tH7uO
         iDj7c7dgM+ZJDbpbvFZBA14S/vcoWRde1YXEFpdICcD8on30thukRKozc8c1ch08RSzv
         grmQ==
X-Gm-Message-State: AB4q+uHBf59IJ2ScgcwkeWGM9NvXRAgLuDN7+mfJcBkyLOlFc14FhmGV
	TY77cjNvF5K4y3EKlV8X7trBgDppA/gj0zYgBFZuut+1EnDD1xIHRAT+J7YagGwvwNONS9V5g0+
	YZDswWjD+WBev4d6llWP/G2hY7CwEMVhTPVq7xMCQAHDfrsn6uQAKnWUn/5Okp23Sm7f5
X-Gm-Gg: AZFdTZdyyFvtmuZzFjx/5oZY9HuCuRayLd0icb3JBSN5SZt8iyWhqu6LcIenUPGeOXx
	sf+FscadlJNjGuQCVj4aMZJ8Oyyog3COp8CiTCza8mT7PC9AtY0/K3IUCCVjL2q0Snst5NfNYj4
	BUk7M+QjdWjOj2Kv/UqEAietIpio2zqrMM6HMbU0RHQpBDFIuTmh0zt74he42+8qCKLeEpnid1A
	SA6M+QbuN71LH25yYxRq3sSeHdEVSqYQ0RMvLpZAhg9Xb4UYcmqiSOMVKowOS7vL7k75zm+06qW
	1mkWz2xaOF552syah4K5GnPauI6hZStvxMN3Vy3vdzPrNPKsqIxBRQ1QSJUxlX10JTttm3sZ/8H
	MTdGBwV2tDrp07AVJGMsDJkiO8cyY6KN7U0kpRfmQJ3cbckPFG8pPnpocIcnZXAR2rfjbZgrmm0
	VGgv6jW5cA4pjcz8qe12zPkUQP7QjNg9spLQbGo2wzCtEgWAwp4SUEyg7AJTEy
X-Received: by 2002:a17:903:468e:b0:2ef:fb1d:f6ba with SMTP id d9443c01a7336-2f1ba0c8bc6mr86526155ad.14.1796639753497;
        Mon, 07 Dec 2026 02:35:53 -0800 (PST)
X-Received: by 2002:a17:903:468e:b0:2ef:fb1d:f6ba with SMTP id d9443c01a7336-2f1ba0c8bc6mr86525895ad.14.1796639753035;
        Mon, 07 Dec 2026 02:35:53 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm48736065ad.58.2026.12.07.02.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:35:52 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Subject: [PATCH 0/2] remoteproc: qcom: add secondary GLink edge support
Date: Mon, 07 Dec 2026 16:05:32 +0530
Message-Id: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPSLFmsC/y2O3Y6CMBCFX4X0emsKDC1yte+xMaQ/g9tdaLEDR
 mN8d4t4M8k5+XK+eTDC5JFYVzxYwqsnH0MO5VfB7K8OZ+Te5cwqUcmyrAU/jz7897TOc0xLT2h
 jcDrd+40OOHIQIBtzFA4BWV6ZEw7+9jb8nPZMq/lDu2yzHyLhZc3qZcfYhET6re6KXVxJHqPhH
 21+4j6tiV+BC64doG2cAyP0dyQ6XFY92jhNh3y2faMJ+Vb4pSs0GqMqBaAkiFqAcE1bWVmCat3
 QDqCVGY7W1ez0fL4AbPH0rh0BAAA=
X-Change-ID: 20261130-glink_support_secondary_channel-40465b90de4e
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796639748; l=1704;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=6UqN79udh4B8F4+SaZXyzeYyJzeg360uMppTaMMRsBA=;
 b=UGZVit/L/URqOKr0ls15pPw9LvpAHJiOQQYnnc5WsEk7oxZ13GhKAoZFHGWCuNiPsBUdZ4EnE
 CchLye9To2ODivHhErvoNLMA9+fPvWFJTHtel4xH+EI/mCnMkSOZoLg
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX1+OMv8K6di46
 H3VK+9yRlzv4RG/mkmFeHhfomlhKtnTzVqe7II/U0jXvKZ860wKvgOkcXYlVAsQqySBaU7Ljzum
 VAV/8ogrC3RpwmovmbWkMf8wGVFI6R0HDwWA0XwErav5W1y1xM9iTH956aG4ZMPDxJTCt3W4jjV
 NuQa7MZKbMHD7ERzPGNdRPks4JkZ9L9eJIEDu2CUQebOk/9HC5Fslk348L9ZShor+cmaRI1GyPf
 2cNqFTC9sn81VWD8R7IMZIUh56ofAp20xpzP7LbexUlHwajXqZXuRz8lwAiwxfIcH+77F/5ZTVs
 cx7ahkwgGM1WDNNKhf8J190ZAjkPxhdBVtKidmBzXyDoD/AQN+77ntmjPt4EY35jHJxjUAq7hj4
 m57xS0TbCkyFpBx+i9wjX+DTIwAd/tKrzbEa8nQJKU35zO+M4DXL4KbgbgyzZv4uTmJgVNBECqH
 hjFUctCAU7ZUr56NW+A==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b168c0a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=1lyGIAwXWNzuuY4U80MA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX8d18HGIDDHzo
 1pJsGF1WdBfS3n+Qq8W2y8CYFXBX+ATDjs6xTDRb/yWcx0i+khwjGnrrWgDrVAZXoKlY16CWIv5
 r5TZBS4vPs+viLultEDfjqM9lyOCy34=
X-Proofpoint-ORIG-GUID: wvds46r2rQcLpSAVkOKCR5Pa5nWomILo
X-Proofpoint-GUID: wvds46r2rQcLpSAVkOKCR5Pa5nWomILo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070032

Glymur OOBMSS runs two Zephyr processors, OOB-TEE and OOB-NS, under a
single PAS remoteproc. Each processor exposes its own GLink transport.
The PAS driver currently looks up only the default `glink-edge` node,
so it cannot register the auxiliary processor's edge.

This series adds an optional `glink-edge-secondary` child to the Glymur
OOBMSS binding and a generic helper for registering GLink subdevices by
child-node name. The PAS driver uses the helper to attach the secondary
edge alongside the existing one, while preserving the existing
`glink-edge` API.

The binding reuses the generic GLink edge schema for the secondary
node's transport properties.

---
Anvesh Jain P (2):
      dt-bindings: remoteproc: qcom: glymur: Add secondary GLink edge
      remoteproc: qcom: support named secondary GLink edge

 .../remoteproc/qcom,glymur-oobmss-pas.yaml         | 20 ++++++++++--
 drivers/remoteproc/qcom_common.c                   | 38 +++++++++++++++++-----
 drivers/remoteproc/qcom_common.h                   |  2 ++
 drivers/remoteproc/qcom_q6v5_pas.c                 |  9 +++++
 4 files changed, 57 insertions(+), 12 deletions(-)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261130-glink_support_secondary_channel-40465b90de4e
prerequisite-message-id: 20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com
prerequisite-patch-id: c5db58e32a1a06a033f49f1f8d8832ea547d0fc4
prerequisite-patch-id: 068357139f2f3cba004884774bbd1ff95aae3a4f
prerequisite-patch-id: 4910ca982a4d29664cc703b6970735e25a06e3ba
prerequisite-patch-id: 1344a9623a44100b40b29f49755e65de5523fcb7

Best regards,
--  
Anvesh Jain P <anvesh.p@oss.qualcomm.com>

