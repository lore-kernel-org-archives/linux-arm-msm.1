Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591102;
	b=aaWkluOL4TYNbJI1SZS5tNxJYoBEUFDpdQJONz6T7AsJuvJl4Zq9hBGKxHuiwlUN4RRN
	 7khQ824Nf8vBKkz0Pw6GtadNUW42y4IPh777tFhNebXYYQ+/v6MySWQKfmSgWNLMBXD5b
	 lKewMzkBwjp4+dBCE3HSyTguIAli7Svu1+whZ08KJHK+T1sgdqxLlqGwN7yualqCeNpEh
	 cCMBkJyZ2Vf42syE/weeKE14la5rezj5W1x8qDNh0vqsWrH00LS1z0zKEnj2U3itMT6sv
	 pGEazJpWPZssOjfOM7NIIDbgj6eWu8hE8s74VhWXzIfvyJZmkALlA9LkA0ZajmDPQgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=;
	b=bBdr6aGdSVWq56AdH384uXnkv39rjuJIX3Tmd/TS9nVjaF2FAbU7W/yjA9DCj0JITgZB
	 IfyjGj0XoG7IBKmR0fv62WlfHC3HYF6BFptKYgAEzoGj5HdS3waMDXDkxcIY9x9cRx8vM
	 tQhoA5BECX8lMvsFcwIzHbYUq74c7RFwxbwDfiq6fPBqfaKZ74zwzxAsMCcXnoFMtZ2jn
	 JKBfJjbCQbzmxYqUv/VnRCAXY8/SGbdb1k3zmDdz0t0BRf+GsVV9i9GsVcqKfW4xE/+FK
	 MNp+gk66QNOVaQUoJUkimftCJybXX2Q/5JUPdg0IIftnCnIE5DOXSyrJM3D/DkUIMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YONTgwLq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GW71lrWA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E768606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E768606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YONTgwLq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GW71lrWA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4qRa3006554
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=; b=YONTgwLqHYTIoVw2
	Jh3Oqg5G2MtxtIoHVf6bA30bIPZgeXlBFpSzDRKqusma0EgORyvDncOy2+N60Wlh
	iZHonjezxCY7D7kkg16SREHvpr6lSA8Y4Si5sOyIcd91WJ6vjgzQ2q34j1I4q3kB
	zZlxluE0W2cUES+RIYnRjuSnG52iFSvpYRq0XOleZSbD2kfjYUurOxq0G3hMK3sr
	E6gjXZ4CmaGDZi5POY4kl8agRj6tpjNNndnvAyE0AegZbwvdAfu1vLyeXeYbyEOi
	NfZJYH1002n6Zo5kEbwz+M/Q6mFk6kPZxtoGQc2Fkr0NnpjdW/iayo9M8SoxEer+
	JTzeQw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg5n2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:41 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b95f6de924so1994965a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591100; x=1798195900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=;
        b=GW71lrWAa8g9zBxy2YiKGIqYsS0DroFbQ64B/Rx5Hlf6JkfpDaYC+8shDBo4/Ti5yy
         OyYhUKlUd4KFchkiV0jhGHEgXmzsLRQ9MibyC1AZOH1XX9Gm/FOgJwLQd+VEYN48XxvR
         UgDJV1kMW04B1yjYizc87nG5NaIKdX9kbhtk9KucOIj6vyMg2kZ+1VsRuuHqxCmNNU1I
         l/o00Bn6jyN9RgPUISujtUl0vqoqeaCnM3nbPW22P8bKXBdsl+X04ZKlgqHjlIFEptwG
         w9S/n7tjx3q8t7d8uUu/JLVPacLMFy5KFVnc1WbCKE5mJwPYFC5lvBhbTDBRtfwXA5BR
         KJ3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591100; x=1798195900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Jx9q3dY0/gisnzzTxSAJLGQPlLdKeFY3JLMaMmod44=;
        b=BywtbWX9UPws3pIne1rfCCptR1n63LsMVqiXD6V4isZWelwG63r7ICljyIOYRQoOJa
         mCdbdCtYdwoBWjszeXFyl31w2D6HOhRHhvKFP59MrPGMV4x+FrdzSQPJBSyFneDJs8Qc
         nsansMbp5VNc0mDgKC4c01ypJxAiYuKkDWaEDru21BubCy8sjSRVRTeZRvTn+HndHCq8
         CUl3f4ozOOZfBQWvp3wtVjvEyjo4QXkRAtshoSm6tEXpoaGU9Fltcsx123jbAIzjHHNM
         ZZVGozRJE3I9YOIwbRGlvtgGNcfH+vmhJZAbIvmL+b1m0M0vn30uEm3dfVpDzRuvgRRx
         VB1g==
X-Forwarded-Encrypted: i=1; AL+hErEnYle2QfXEibASe6kvlxGfQqQugyHKNqKIkjv7Xf/A6AT1btnKLPEX0BXCFa8vsXWV4ImPyEL9KbDzL2CN@vger.kernel.org
X-Gm-Message-State: AB4q+uEVL1I9WZjJPRfTGI8FFBPpK7mlKD89fb/uMMju54hMqPV13no2
	2o9EmR10DxuvSnZJfNj6lqTL9AhLJpxDATGtbGlWm82QG+bM0hmNqSzLZmhun48QxBlbKqP+TTe
	4sYoTarRmGq4af33iXqrDvA0lq+LbF4zh3oBvmVt39XihtngO4dVqe82tsyvscvBMWJWq
X-Gm-Gg: AZFdTZdVkYqyKNLZUgRa6ZuK1gXgMTKc8dw6zceyoPMnvj+u7bXkoC+t3q8315dCMfG
	jsvM54BJmUx2Kkm2aRAao5tYLd+rTxgWbLRfCPyWdqL5/gxEk5o63VuRefoowKG73ydDg9sXPP6
	QwVlNMKnNBZbwsmXC1rQGew4FPNe98NIw82Bq9V1O1EmVOBYoTSWEyRLLFuHOU1f8nPxViSAc6M
	QN8DpivdfQBPQh/tXpqzKYKO6D2bKt1jf36XI16di5IKX3/78Fw/sf/ENrdvqYSexhntc0QrJJm
	101bKB+/NW712B7Xc1E9sRRlaTc5UKw0DvGA/6VnBEotT7tyPFd2Hk+aEls0yHE5SdOGE8ptIJL
	d5LJ7I++A8pMkQ3NWcpPHejL71pbRrIrTOTKWg2y+db4zRGdrWNlxCQDrA2pS0wNpKLylhH6Cy/
	ARfkM7yvo1czYgqgs=
X-Received: by 2002:a17:90b:4a8b:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b98f6733bdmr1549370a91.16.1797591100144;
        Fri, 18 Dec 2026 02:51:40 -0800 (PST)
X-Received: by 2002:a17:90b:4a8b:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b98f6733bdmr1549347a91.16.1797591099685;
        Fri, 18 Dec 2026 02:51:39 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:39 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:13 +0530
Subject: [PATCH 1/8] clk: qcom: camcc-kaanapali: Add MMNoC voting for
 camera titan top GDSC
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-1-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: UnZIp2fRBDsrwqG3acjLg8WNkU8lI7VL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX8iSqpQrSLWQS
 kz4+8Gs+CfuLboVMwEWZqMokU4gr9e8bX1XBzYU6smxSsJDZPOGnOikPRCuxqAieqAflXlJmxAz
 vOxAXNKsviDzIaqPFGOEyLgwyXJIBFrWo/k4OfPF8KlTOp8KeJqnVLzDu9C5bEmV2N0psK3eaYP
 xNU8VSIRZrhzHhUqIrKMvyJUk3yoLJzlbyWa6mNw/dQfjGNvUuLQKF0HC9P4t4hqCWBC8M6WoRP
 CDYeBIEbbEZyGycBkfAZK5yKm3QL9hlclXPe5ixnDMe6V6YgAnjrQv4J6uUBI6YuimnVwmtcOEC
 UM6JIv+CtWCbqi1mTfe/y9OuDeoqlX+PRFtopRahMzkO/9ln5aRIwFAGtzclM42lT7PkOapkC2j
 WQFCxeKk4QWbq37xqXvubwAEtZ+i15NhoHYFUjiYSmibMfqSQ4VJx/dlirIvnt+0/Xst1ODofMM
 zIGyJoLOPulW5S4GBNg==
X-Proofpoint-ORIG-GUID: UnZIp2fRBDsrwqG3acjLg8WNkU8lI7VL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX88pfsH+AU2P6
 pUSynhIFQOHdJw54/+PZoac0cBuC/+7x9xBhdHFunOvUhYS03JAmMrO1Ia+P7xKTwO0SDA4S6F5
 dcgeAEnMSg6syhBGrGRmeLhNUMG5Jyg=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25103d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
Fix this by explicitly voting for MMNoC bandwidth while the camera titan
top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-kaanapali.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-kaanapali.c b/drivers/clk/qcom/camcc-kaanapali.c
index 50bd19fdaba00e91475934931737709706d64ddb..91e7c8c1f680a13b0ba737a352c2c072660d2714 100644
--- a/drivers/clk/qcom/camcc-kaanapali.c
+++ b/drivers/clk/qcom/camcc-kaanapali.c
@@ -28,6 +28,10 @@ enum {
 	DT_SLEEP_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_CAM_CC_PLL0_OUT_EVEN,
@@ -2385,6 +2389,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ipe_0_gdsc = {

-- 
2.56.1

