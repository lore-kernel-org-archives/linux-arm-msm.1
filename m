Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826914;
	b=I+JElvMenuYPQhXIokeaY6MrTn9W+eQUWI3GQ3nYATTlJqb6ZzJ1YJDYIVTtzJRX6rYQ
	 ekyM57c8Du8X67BULEsoaeOBnkqkBrnBRRmluqG+OgSM3fxf0+bb0qconiw/2ZETwZfZz
	 +Vqm2SwsKY1+VJTDgaSyNsdn3cg8NhJqCBaaZwjVTo10817JkxYDlRZqYVueO5rSRrvzr
	 HPHSyyfrVxd2NTnP9yzcGq9Pwa4ZOI6wEzadtKDjMG72fcgqfxXUym5FrwSMPbI86zHw9
	 QGK2B0Hlj0hIiWeIP6GCWy6R7hEqbdvxRU2Rg91MtednqC87IyMdqRu5Cz8XX9N/TXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
	b=ooGnJxmZCQDTiPJGNJQo6wM+kqMRMRAmmotVPPgrEJaWWmcavohHN1H0xw5MkZpVMxvb
	 bp124+rxZzv1cVKmXbbP4lm5KEk0urySn/c2puihRTq3Q5KYLtfviUHJQNYXWnAcqZGZ2
	 JexiwgeIG0jNFWfnJ+ezzJX1RAnTYzO9JWL/dBrMgb4iI4iRgDIIq8440QwJX5jOXeMJt
	 PVOpkiWIv44QRCXetEqEeL0xMCw5XaQOhF6hR9gUraODtS1O/8clamF2IeYcmaE+jiXRt
	 hck0phaFSIlwNIIrk5g6uVXBDsoVbFhhkdsiGoruSYAaYA0plK4LIukNGLr9ko9hOSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLZpaRyZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwQ0ZxkP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CE4606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLZpaRyZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwQ0ZxkP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0uvLW3127681
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SYepDQ3KlM9
	0v2o77BHakUqcyvPzmBnXpM0qWZasThg=; b=bLZpaRyZhSiAebNwxDGWn+hbPeX
	LkOu+Cg92hiANvQx0Be/RWVrJQNrQjaSgdqFOR89pijryPsGXzqPB+CuKRKUFzNS
	n9xpqe5i3xreFiRkqKVIfnH/pKMZbMaUkpwMsJrt0xPLxy9wG4nzWyU6JlrznOEt
	XMOA6m70aerJlKk7/9zmGOfew8MjxTQ25rT7V4UbSb2svBcG29wVw5lToHQxtXlA
	VSRgEHryj22XZrMHKpVPNLQgsNYeeaEzMOS76D0vIacQhWcb8cOv6wMT8Wo0mhFu
	Tj+oR0UfMJmfAKUM69DbGduaKtSiQ5yhsZn8tCtUAz1FBKDab+yGo/XYFMQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4f82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:21:52 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso5447600eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 20:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826912; x=1798431712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=bwQ0ZxkPZk2m79Hjqsgc2iASA1kk9ei2Y1ovLeWTEEpE8Lo6kQqDT6/4sJSElqe/1O
         z8P4JxBLLVOl3IOh6Z69CMh1PjYYf+UwopWDbCacOWiumO4HUyMJ8ziIwN+PEqXsNUcL
         JH4Bkrt1q1uLjVSOvJyL0m8cb6jXez75cYwwRMgySHre/n3YBs0v5c5qshOOd4dEW6T1
         Fsp1NfKni+hqHKLv+tY2VjexJtkEh10GwrB/EIJZF41O/ChB6rbqER+yWj4qjxXSAV6r
         SXPVFyqYjNcOZIEwNBHreu4rqHtsEsMBIFqUeEo/bLQtis7Hl2zLhUL7iXsz/v7uG277
         yDiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826912; x=1798431712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=PqWDBCZZ7zfPHEjE7gRxRVN67ikLopWVV/iZEtAEOfE+d0/DqgSCWXt5pWGeQImLpc
         WuVqJOd+fkxQmXiroUM1pbOQBArq7qkNxTLk4TX/pmsMoiUdbQt0ALGCgqWxB9YZNhPW
         rkHmdywkkHKk4q8epOUACQFXN8thD5CLttKYBg1x/35mjanL+LbxNXlg6lpxb3M4iesC
         ybg08k/JltIEeomxwqV085Lf/g5YZbspPaCVe+zDUWxHLHbtUNW/eck9nF3C/oKri1gP
         QCQoaHlDiBhgzUU1JozS1X4bqqn0dO7IyZYf2ENGxGOzkEnhGeWBypKs+rtPrT7ZSrQm
         AOEQ==
X-Forwarded-Encrypted: i=1; AL+hErFL3oq2pl6ka0ceL96KJlaIVXmVsEhekKN1Hd5sJMBawlmjO/AshIKXl8n4gMrucdfUw3gh/EkDfj2297JX@vger.kernel.org
X-Gm-Message-State: AB4q+uHbejDtLCrDwX0j31tnaZ3RcIxJslo7vyMu4BG7T+RKkCmKzB7d
	8al/DznGmdHw1NbCqVV2Bo6XOO6cYv/Czvp7R0EU3+v9VseTxBvUcAmJ3ojOGudNC+PfGmNHfaE
	USIDO95RDfe6cJ2MAPYmRaDVnbb0ma3x58qDS71iK+Xr5MIVCxjKXQL0ggybZhfIpapDq
X-Gm-Gg: AZFdTZd+EjwmNUZNXesjuT4ODF25tl49Eq0fS4ceJ3OqoOtc+pSiCab8Z0h8TAqoYhF
	/TIGGvRjBSsajjkaNg2wkIgK06dEryf/fr6P7H/OkKbZck8gqEF2keiIj2NXt2MawsrzqRkhNvH
	hsqZ6nrmo1L7pDNhJbMKEdiTnTOfpF+QLxx785B2Hkz8MIMO2uFccF1aDMeNxqSNxXZUFyyVTQe
	kUWEoBUVwrQ9BzW4ffwBBEg9SRhbfxK5sThV+WOpKBjHeUtcVBZqWJ/dK4yNrANcD8gCnoVMxfm
	D8XmqEoyvKbgXw+L8QFGUOeuFsKq8ylV7IhYc8WTm2nRy8gk07eTVI0p/wGdTzmmRTLc1CYHgIy
	BOBagl5UktlhMJsugRlQmpp2KUTUI2e3x5r7de7twMJ6+AF3IGsqeo90WK2nzoW71UDRBVDe8UD
	8eZbh3lR9bPKmjIGjKe4xGmtqxXAcg8efxppXyrhA7R6M=
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr8200824eec.16.1797826911866;
        Sun, 20 Dec 2026 20:21:51 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr8200797eec.16.1797826911332;
        Sun, 20 Dec 2026 20:21:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:51 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 3/3] arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 12:21:22 +0800
Message-ID: <20261221042122.589741-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX7CWGXhTiAHXz
 K5OpK1z+8Nk9qLflccbFk8S0xBXdENyqrtFzMdXoGoIH3DTNTqlCZik3rzkNkDITeCLddct3KSr
 Udc11fkzbNqesdcyCh19vqbxRtLbqEc=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28a960 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=f1cM6hnKwqX_T7CTJdoA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: cbTw4RaOMZDa5sjLyg2Y4a89IDkhEPRM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX2u8hnGi384lQ
 F7IC/m/BQZcbt50KKyKxYFyDWDR+r66spHX9P3NFonykPC2szp5ahqegfWK9SxLwumKigYeaA/R
 o/2BBdyua/5Iq6u516N9lbL0Bk3Qjbgvzy/JzuxS9qGgv31FOcb3TRnkHbdgZnCS5IfAnTHkq3i
 MfkMWuCGLNnbw+0JERrvQj6WzBYX87hrlilTjYe3iu+CyKWIu7buqcm8tZDE7Rl+2B/YAOER7fo
 x6czr8pkDD3NBBdZ6Vq83FsSNsOe3ALyoXVJHTwXgC6N/XFsl8Jypw7GJ8vAzyd0+9A/vwnH0jn
 aJLa9ooze49ho2kjIMqG41u6J7ibSenWHZ1svuQyjufX5jhRg7PSzSF5CcnQwZf/zAEbrv+tzvs
 DfN3uQBIcmnHLoCu0rpLpwWxjdeeb2xj8gTFkR1vmkvnTV9tml9dfknqAlTRIg0P1bPOsSW/r6m
 lHLGXG/x73dQI/76bWw==
X-Proofpoint-GUID: cbTw4RaOMZDa5sjLyg2Y4a89IDkhEPRM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

Enable ADSP1 and ADSP2 remoteproc on the Nord Ride Embedded board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..602d0197fa3b 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -803,6 +803,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

