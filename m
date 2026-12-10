Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887282;
	b=Fu+sKUP4XLtQC5Tvz4rUS74gNZaDcWkgf8ySZttqozWeC4jwfcE3znJznewuYAzheEAj
	 Bbu898Z4Aq4t6BV7zPLxgIQBwOThQ2IHmv75fiLI5iOIxT37i+w2qinit0msgyycIp+Qb
	 VaI3PV5S32x4kiSXdKz3POiM+iDGtjG7nXtANFiFnu1eDM9WaLb3OQ5S8h6OjQ9Cf9N/A
	 6vEp9Rq40Pq6ijheIyAGWn1VCoEbZmrn29jVyv0rMF147Ji5FyXjF9+6g6b+GMVKdmCxB
	 7imkKAw4CbX9yS25i7RODzbjmiQ9BYn21MKT4VUnT9mBXctrq1QrtkHimznyJAW3sOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q5Q3hDVWI/+hl2ye5MBcNmryNwLL5CAbUvgikk3Bj24=;
	b=c2EkvkYQpK2QNiAaXLQOrydT7+UxlVOpHjrC+iSfbJr1DT+wTAKnu44gjfWNMTh3Zn/N
	 37D7WSSu02YFhrmmD0uKQmqv3oy/gJ2M/nhn/rspynnSx8oIL9qTGGHCSJVa73kemyzYA
	 rjl7o88hUAbP3FbzdGRbR2NuDrgnMhxlH7CeW/RllyLo+PPsSCYHgynKE8FqrBhWzLIES
	 nIzLNdYp5Zqdl2Jtb46gUVS24hLfrUCTmkT5qZdXPClBDfcZAXg21xmvgBRepVMqsGTwe
	 sW36X4rgdEy5CEgqDhOZk4crr2bIjMkGo/YO59JmB2DcvVY84z93WDW7AlP+1zCOkZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KdDgGvGL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ez0WYjsy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7F9606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7F9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KdDgGvGL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ez0WYjsy
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5xu0Z237506
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:21:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Q5Q3hDVWI/+hl2ye5MBcNm
	ryNwLL5CAbUvgikk3Bj24=; b=KdDgGvGLmEWuVT7hbcuYx0952Ztr1WfprNwkl2
	v9S1Kni648xH+Dla5j7qb2oRaj007PtU6onfLk86h0Ls8eGQbzNOfL9xYQhfq/en
	AyC6im7i0IdcK6alp2FBb3WsyiizvS6/ExJinYD9jcEafxMRVooXxd4vCNBgOUd9
	tpeKmMlA2CnwdnpJBkjHs6c9t/V/8BOPts2BSvYKFYi181fv/lZJcSlvOBXs4j/+
	tN1nRsgCOKBWtrLVrwDUY1DO+CaPkqIwr/GucKCQ1IquzBDx6iouwAEdshwctA5G
	QlB3wy7Edpi+V6u4dhiQyBSJjLaUIUMdILjxfgt+vXlsbMDQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkjfc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:21:21 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1606109a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 23:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887281; x=1797492081; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q5Q3hDVWI/+hl2ye5MBcNmryNwLL5CAbUvgikk3Bj24=;
        b=ez0WYjsyCECFqdkyTc3iwaXmpR/9PMH25aMKf6eTga1S6CsyQXmIldP22xByy4cbZM
         61N6W087pPisoQrRNLcFRNzecjBwHnyBigYRghk6qTR2g6uPLhD3RuyBBQKVv36Ms/D0
         U2Gg0Ls4QDJrPKHxqj94J6/diQFbZ+LUcNNVsUFiOajERPOXNwH4o29tIDoAwg7OgTPe
         Q65aW1ZcODQHGTra9rP+rTXqUha7he5T1Bcy2uVRHBf1/DHfIxCNSqlD+xwR/zV00h4u
         EX6+8imYeXkiiNBd3lcPEQWtE0eTrqr074GU+MTOLUiDF5EBxhhGlxCzynbSSkup2eyB
         oDCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887281; x=1797492081;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q5Q3hDVWI/+hl2ye5MBcNmryNwLL5CAbUvgikk3Bj24=;
        b=UDgP+r+H5uII0tesL5wdpug69ErVlpNb0Y/HFIwOzvF+NE5yQR8Me3QY3uJW3u0avv
         KAohjSQF3jHVEx5CpSM/wlxNSkI9UCr50ww86ofxf3+VZEfr2PZV6cO6uh4TYiWDfbAH
         52sR1bTrVaBeO4yCABK/EZsvsvn9gfi6QDrhoM7vCyOaC+4phZWxxYoB0dIIonetuGiY
         wBvilGO/F6k6eEuIm+voPPYFaYtISR481d5rWZUPiza93DkfFTF5h9I9IMFGOI+BRxxG
         DzZgoy907aUcJmzLdXx6MH5qGio5uHQBXPJdsXGTygJaDyowyf2yEhEicZah/kFGvICu
         UJyg==
X-Forwarded-Encrypted: i=1; AL+hErFVX8y41IDbUhB/Z7qE3b7Qvgry6PhpQ3vjAV1G3a8k4uGXah+nG7pex/vqTSYA+CTObrxwDXNP+JE6RxbV@vger.kernel.org
X-Gm-Message-State: AB4q+uGKYL7ACnijt2xczszkF2pCkbUAYdta19NwFpEmVAhyNdwmZraM
	PkyACMCbuIPFgnSy5TljkL8tkep13vzHwnm1COAXaJ4d8aQmfyBr8ZRAqhzTLrLc4Nz46piRGeE
	6xtKyxkNRWwZBJATipDr1ZbRQQMCHc3oPOvXbY6RPNArmYXxEqRCu/BShN/b9EU+be3znpM+LiD
	hc
X-Gm-Gg: AZFdTZe20vdxoaRjIfG+Fi1wY0X47/A+KZlAz736UVSKLJn9qDTwIjfFrIJmqFEre1J
	+vntw4WQHUE7ConRB0HvfgWhF8rhh0YeTxwUlvWRu7JOyTzO3a/Hh6XRtETg4F5ZJA0j72jAMx5
	ljxqPmsMaNueK965njMfJkSOnVWTFuV90Y8TbFifnT1f1v5nLkUaKHBZhNn1ZQYziMvrcNirTUR
	IN5o0AijsGRVLf/W/2ZHbtKVkmbdMr2bvZmAAlF2FeooRDhTxDj7KmFu4JM3NNGSRIXqTqAEpTE
	E6lSE6nfOD8iKKT56Swa8wFnK63SUdg8fiJ7z21286t9BhuiGMfDtP5FnL0W347Q5sEm8ri6BQM
	dP/L5m10tV7KGTGlsmcxaYNOV3zpAo2S/BiZ42eMzFPGhAseSGLC4lH9r1q7ptStEOlcGL8LypN
	K+N+u5/bTG11mP2nWZTcNmsjMtoaqQxIIj2pV0Q+k91jt6/qSStN0+2ulsrtXkPolwJq5M0g==
X-Received: by 2002:a17:90b:380d:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b86f38687cmr4953209a91.5.1796887280714;
        Wed, 09 Dec 2026 23:21:20 -0800 (PST)
X-Received: by 2002:a17:90b:380d:b0:3b4:22d:e066 with SMTP id 98e67ed59e1d1-3b86f38687cmr4953180a91.5.1796887279987;
        Wed, 09 Dec 2026 23:21:19 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0543f16sm2059959a91.9.2026.12.09.23.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:21:19 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:51:10 +0530
Subject: [PATCH] arm64: defconfig: Enable BINFMT_MISC as built-in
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
Message-Id: <20261210-enable_binfmt_misc-v1-1-f4f81c7db2e9@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOVSGmsC/yXMQQqDMBBG4avIrA1kshDxKqVIEn/bkZqWjJaCe
 HdjXX6L9zZSZIFSV22U8RWVdyrguqL49OkBI0MxOesadmwNkg8v9EHSOC/9LBpNGDxzi8hNa6m
 En4xRfv/p7X5Z1zAhLueJ9v0Ay49PxXYAAAA=
X-Change-ID: 20261210-enable_binfmt_misc-bda118ec1680
To: andersson@kernel.org, linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796887277; l=896;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=ogoA0Y2LQK4bAoUO/Alo3Oll7EjguOh3QTtaLTJnXlI=;
 b=0eH0VZXwyalFJ1BkAXWlZVvdF5TDNSngdrjK0x5na2ol1ScAZuYLnRleMuxv/zmRbxPOfv1Rm
 SJeXtTyT7z0Aj+BZrQ43Rprfn0VGu/wN5sPctEuRkVvpzsOKGkuUzuN
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a52f1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=DpqPDEqfASQdQw75iJAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: mdU7_yX1M0UbehIRrTezzH24vauX5VB9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfXxj6ejJZN/IAt
 LbnE/kyA1iN2wVUOYv8p0gk20o/ASKxx/VuuEe+DM0pKb6yQX4ViUHurAn2GbvHQlY/PrVJ1vN6
 fgFwAHIba2kWW/WrUi/z4+11BIydBig=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfXwyVLTIMAhwr4
 JhqM9Y6NSNaaQoxzWgZRHbRvAEQOZ8R6+EDtl01dkmrooiBEzeodbqKkIZGOvQOqT99ILsw1cSD
 IVcFMaIZLtq2qwJRT+9w27GeVChQd6lJx+EZQo99MHfCXNPS2gW2KaaXM5eIYrmHBtvOSeRKtcv
 a725piWz1E4bE2B2yMzB6UN45hp6cnBvTB0bfXbOXsjXb8Bq8TdwPpsRMdcOmJSstyyK/fF4Mpd
 fv4bsSH/9KNJpB1EvvS3ePY/MfyISzJJFMXDJ5BJbu6AVFSu/N+U6iQzOPQQaZE3gH+w9FLktgQ
 GSxCJbies0b13aykleQebgnyNwpcG2drtgSHwubECzblkZP041Huq0dlFNWgwewTV/g6cUmlL8K
 mVcZO10RKmt9CQz/PgQTNJV7UC2ppNwqvtfoqJs3kImF1EPH/N0K+CeIg7jE1f/HRBnAnj/xEk9
 v9UvstJq+2QmZ2PhpvA==
X-Proofpoint-ORIG-GUID: mdU7_yX1M0UbehIRrTezzH24vauX5VB9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100029

Mark binfmt_misc as y to enable plugging in of wrapper-driven binary
formats in kernel for arm64, E.g - cross-architecture dockers
This config is marked as y in x86 defconfig as well

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7..06beb3641bdb 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -16,6 +16,7 @@ CONFIG_IKCONFIG=y
 CONFIG_IKCONFIG_PROC=y
 CONFIG_NUMA_BALANCING=y
 CONFIG_MEMCG=y
+CONFIG_BINFMT_MISC=y
 CONFIG_BLK_CGROUP=y
 CONFIG_CGROUP_PIDS=y
 CONFIG_CGROUP_FREEZER=y

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261210-enable_binfmt_misc-bda118ec1680

Best regards,
--  
Pankaj Patil <pankaj.patil@oss.qualcomm.com>

