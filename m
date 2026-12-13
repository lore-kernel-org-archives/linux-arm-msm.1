Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148557;
	b=WQdOySeQn8McTQrafzIW+dNGylDg5BlNIJ6yJKsT5W979dHwJ2V2Wp9pMXB9F2BhSrn9
	 KIOm9adP/iBt4mOpsgumknFNwOs0qE9qhXL2FLhTos9sy1CQ/I5R9EfxD+lJRHFWp954i
	 GY3DRhduZ4X6Zs0BZIjCSB3VLK1gdl0x+Rv2eyKiYJV9SsNjk4yrA/mUzGbajDd0s3Z25
	 7gPd0wQfUGKHq9rPBo157HdW4UzO5neMXBwJih0en/kAE6B50RVUIozyyOs1khyQtmrGH
	 Ch0dLLinhkHSwpIFtaPnKUbooGAIv4VGTpMlRWbDWnvdggE9Exx6e6EoWCO3F0cpjdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BHyqbrI3VyxjA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=;
	b=ibzsAJdYR1iqDdN+wXezC4QS5lMFNEZDAKdWjlwVPvXn+Pq6TfbFhs2h9F1ZulYFlvmq
	 gmJ4klq38XiDWdZjyKYoUUqfleU/L/RDrnKOyRoq+0ruJth8rPLg0AyLQbSZbBQxP4C9p
	 mzy4mQVWsCnr+vW9wRkB7NgSn+LDliDYPrq+VRGq4wqnKQqsHYvuJlWg5dX8QEHlzFRM0
	 bd6A9Qmx3dEnkcPaWEC0luFIi59bob/ioJ7JOv4QpYFataHsJ8fXpldfLwbayPEnTjQfM
	 1eaGlrBJkwzMp0p86Mq93nWLZsmYfu4Fq6ruL7IEHrnmAhfujez3EqHJsuGDViTEClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8IXtZWX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X/omOx0p";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBAC606A33E
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBAC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i8IXtZWX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X/omOx0p
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbVeK3864462
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BHyqbrI3Vyx
	jA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=; b=i8IXtZWX5/S6cJ9yQyqZQTN9h3g
	W4FJEWEqSxGKPXywU3kJOasKVorwyOS6SyCUc96CZN0XwFJSKmxmt0clqa3Bj1tw
	X4PJkuuP8wLtAWF09WsPVk3d0A8BDTN+W7YkZLZxF9Gtfc2Cq8xvRmN6Yxl6vtjv
	pIJiRNqUg2u717HT4RttDNvRsMB/lkY3KGZEeJmyoX2XaDLidVJSSjRbhRGh7dnG
	B9qMYbaG+FHM6bl0JtLdPy9OgxQCKFCPWcxrjxR/pWnlWK4XgBYT9fiYdNFXui7s
	Ix5U1N2VO6gRhD/aOcjYd1evzdN/8Nzsnwrkk1bEKwfO7MvSTg5XTvzApfg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygda7wh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:55 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38531c1a566so7286138eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148555; x=1797753355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHyqbrI3VyxjA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=;
        b=X/omOx0pvZYTPMW5SbMJb2lWRi3C6z4EEQdhvtfkyp1d52CT30P/6nuFohvFTLx8w8
         YW++LNRP/GAztVDgKlBMXeKHSYHreTLxzVVJjBLAQZsCAeWl9OLkNm7zebHUZczUJvhC
         2cGsk8mBs/GPXEGOgDe4/jW1OTf0p7APw8f80oP8DEJZiI0MmLnGyUaOmub2/ivZDo/k
         NJytboIiKa0k6+NJIGVTFt/OVvEWTnNJjJZ+qQHs/I6IuPCsw7+jUzu1JfDNZZ0mg9Kg
         QpCOmuZ+3asKUwSi0lqO/wfNh+TjVuLx0AwP+JXAn4d1SfM7HipLjjnSN80onYhmNXep
         3/mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148555; x=1797753355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHyqbrI3VyxjA4ds69kTEgMIV/c8d4IZx+ca5cg/eBc=;
        b=wRZ1OzL96SzD82HhOvHh8y6h32Olr1scGMcitPwEnsSek90/jJGN23Vz6APPcwJb51
         TeNPrZgpHu09quxv8DYWrtK9arDm3gFKASeCfnfXbmtZL0zhhc230p+8HgG3e4Qy+T2E
         a0zfqdSyYuYc392nIW4RVqyjo0+HTVl3HYlxObRcQWLk/MnlC48sRxTzZn/yxmKFq6mS
         u9PnOq0OvZepHsPABGNbUbhjqYijgU0eP6C8APWJ7vfp3bPSCe21W1hsSQKJYZ+KpQdy
         JPoSJGVnpZM60VYC7U9N1kS95WQonYP0/tEZORl7hyn06x0lM4JYARHVxKQG4MxJxEcE
         x5PQ==
X-Forwarded-Encrypted: i=1; AL+hErEa7kXX+ATl1yPEUhfvIwi90Y8o438pN4sLA5VD7zotbMJIf4GqiVecRW0uc65HCkl1+9f3JqNzxj04KI4S@vger.kernel.org
X-Gm-Message-State: AB4q+uFzWZCtp/HIeJb7Jb/ZsgqMb+lvAYDD9zZU7H1i6zU7DRsHLwp6
	1xJkAwUO9j1nLsquFiHpGDb4YhDK2A9RHYUfizRKYFrNh5xNAFtnnFgIsK6/BHLyuzI3cr+lOcY
	Qgez9ER+ai2nPypYdDBPTgtmPdXVooSckcIfjUc7z99y9AGTh4+SCvJMdB+5iZ8c5pi5l
X-Gm-Gg: AZFdTZdSp+1XZ6VKgzQmtxZAkblA+qAgYLet2J4odtpQUKRs0cGEIeg1q3UeqcjHvku
	oalVndzdKncRdWXCfqwVwuKOH+8hRx7z/LnYn9XCBEBf9Qpe856WK3AV5RUngnSuQh9aVszLrhb
	xYe2kT3CxCVQ3SVEtSUeJGO+oYlpGqUHe8b0jwMFNX3FlgpE+8cOO05nmLOgmeBJEXTLRYqYCH5
	7o6gwfC63dbqKW/tADDNJLDGoEq0KQ93BYT9x+rZkLE9VH5GrlX5v4a0hP5IrZ1Ex68B64WImsi
	6o9qjgjB3xEB9fRepTf4dCKL46zfBIkCJ8Le8JZAqGbhcDqeE6vLcUfarvtoZoaCNz0Q5ENa0Wx
	eMIHOZaIU13HWUvwdzujjmbPv87II6J7RnXJXjHVbq+GEUM78HZxXEpLSEbfPUJPbBYE09W+okL
	h/PRCYyA5tp+B07c44t7VTmvq/vHGxWVzXbc/Mw1nAnJA=
X-Received: by 2002:a05:7300:6d23:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-389fc938912mr3862679eec.21.1797148554831;
        Sat, 12 Dec 2026 23:55:54 -0800 (PST)
X-Received: by 2002:a05:7300:6d23:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-389fc938912mr3862646eec.21.1797148554296;
        Sat, 12 Dec 2026 23:55:54 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:54 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 14/14] arm64: dts: qcom: monaco: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:41 +0800
Message-ID: <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX0OGN/dcfjPtz
 u1jT8mKd+tGb31/rY3SJkdjVTZO3Ma5JrbAGlxpryeCr9MsxeTTmpndMxRb1CfUiTipvoLLXJa/
 HgMt5R8iwYMSmDX5eyHa82Br49PHinE8zRl1cKzdmt9YjcSWOsXv6btBzvghwssT35YlopxCDGY
 a38+D5XU96Hk3vVMI0qDk8ylMqBbe2AmizshuhTp8CBQ1C17Gvo66xip+9r6xeiM7esFj6ZphQM
 DFcIVf8hYt2R8wiQFgMPhqIRF/milsumX3M9HtchCygmN7j68cHMOsGYro9Vp6KYBSSgcRsdjJW
 TpLMk4UAMVJJUL0r/MaRoQ2FnEHfyZstESwOJ7dnY/cr+25erf0FeF3xwCocrU0Z49ICtwNHPjM
 UNNBaGpHjnZaXhygoCcH6VpnpslXUcVx01nytC5pnQzLYfx5z52TE+ACqaULx0HoJVL9c0pKD1r
 X4cCTI4qaf70dOSUEWw==
X-Proofpoint-ORIG-GUID: EYDvXchzRODFOzDJIcyUT0VucPbIoWIY
X-Proofpoint-GUID: EYDvXchzRODFOzDJIcyUT0VucPbIoWIY
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1e4f8b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=srA_BRTXu-QO9EJC2HwA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXxlzQfagkuu35
 0TwHjOzCxRQH1GCWXlUL/vt8JFuA5YXNaPQDzvzieNjT2XWgD6M3gA1E7FGILEmlTnYVp2in+pu
 KgY2BzS7rXthwvSobwvo6fEUbeZqIoo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the CDSP fastrpc node
names context banks 0xb and 0xc compute-cb@11 and compute-cb@12, which
doesn't match their reg values.

Use hex unit addresses for these nodes. The reg values are unchanged,
so there is no functional change.

Fixes: af0d19ea5a31 ("arm64: dts: monaco: extend fastrpc compute cb")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..f3a2ecf4ef7a 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -7901,14 +7901,14 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
 						reg = <0xb>;
 						iommus = <&apps_smmu 0x19cb 0x0400>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
 						reg = <0xc>;
 						iommus = <&apps_smmu 0x19cc 0x000>;
-- 
2.43.0

