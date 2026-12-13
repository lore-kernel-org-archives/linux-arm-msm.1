Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148532;
	b=H9/kBymUgS6xJWnnJquSDzCG/zIe5dAAth6fttfJ9wMapC1ETQKdMw9Gr7wWGxCA0KkF
	 emxsw6/4ms9PtOkIIBfcVulppV7zAgmegCfjkz/f9lmMDROIBfD/fD/dJNsJRLPRw1Ocx
	 CFRx+hYE4TSFL4XphUvVVPXrKCp5R2x6FoYFw8pJ94+lbDFmDCgE64z2lqGB/3Vfvf1Ul
	 qf3qvoAYskFaqwSJikE3G6m13iDN0jIKvf5n1EMqax7fio1baPyfgzOzKF6sNYZ7bDtb7
	 A6aISpdnUpT71H6ANaMraNE921gedrpm10gKoUTsO70rHMyON1cX2Kh06xbcMR7N2Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aF28VMOkARvqpJLYEot6fS54RbfAXPxbeDiARGMHcO0=;
	b=1ELz80X+qbZiwh/t6COg0btwzIo3RQa/i2uUOrYpEtni/tD+HN02dD90VRl9FLE/5MOO
	 EqFiOJhV9XyZHt83ZDyF5vQrH6GnYZpqVxrY6oUGjJiVrO0iEqgQw+p2n/7gWXxL46tfY
	 5PEB8UYXwtXqttIJt81y/B7856BYNRDMVyghgjL9RkuqC55Y8H/ScWDFGxbIOuRs38aUd
	 pdTS/2ijdSekUXvrT1CQlAd+PBY1eGz7rbddbGbkDugfpqEq9tiHhzJaNGVvBwB6tacNu
	 JaW0dap99Td16K2L+7pGMFY2BozDDoP79NObyX7JM8+K9z2HMR2EMkI28f99Vldhweg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0fLQQST;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VaZF/b05";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0AB606A696
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0AB606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E0fLQQST;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VaZF/b05
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaadK4138333
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=aF28VMOkARv
	qpJLYEot6fS54RbfAXPxbeDiARGMHcO0=; b=E0fLQQSTMedMRwrgPTnWRgSelzX
	N86nSYfhfbBYF1aaGd3a/DEwBzWI4Ic8h213FCoMt2rj5YMeK7ciACgFzDpp9HTA
	JI+oxujBNb5hsmLnKiaHKZUZ+KjXFSWr9sRb0sdqhBmzZJWWYRezOKKsq5qRHGcF
	j0bz8YWgMBx5ET9AWg6i/9IXgN035bZDT0K7qkdGNKvLGQiOPZ6lmZxDApeB6P9g
	1lysfftmMUobymCEh1MGre7TynwhNmQfntNiAd3YulgNUm8Mu3sSQZvFkVu3fQ4o
	uDD/Hf+OadavyBk6qt8gD5I/dpHWGApY4+6OW042KfEoB5bVz85T584TqCg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj327uf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:30 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so2729003eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148530; x=1797753330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF28VMOkARvqpJLYEot6fS54RbfAXPxbeDiARGMHcO0=;
        b=VaZF/b05YkCt62+Anw2/VLteD+ZwWwNn8ypTSRWJlR2hF6BB63MS2H2n0P3QDjcKXW
         1xq0H9TzPL0CdvQPKULd3GPZb/d87gZIuC4AGarpjnRcTr8ywDuTEErB+In4Q2fMecjY
         kgfBccK9VTXf5WKVnWrKI4+SXKBROfbIS+WiCP/APPuSq5/Wa7RKghvMJkiqETLforGX
         BUT/IpGHM0+8PyKO/5Y6rdmD/bVZhQ2MpxUS83j8+PqA4vkvC4GXQ7TJMQ+vNUlGsQgJ
         Lug0JG8pJE4aYsrweXs409vkrHXURhgH182PV0LqVzn4aY5GPDZVHNfpiTOG8SiFtWOe
         OoRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148530; x=1797753330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aF28VMOkARvqpJLYEot6fS54RbfAXPxbeDiARGMHcO0=;
        b=W0vzwny5b0fXaYLEFFThwcHCOfkc+7D7GwCqO8rbnOcrjIbhvEzJSay3/BsWHT09rj
         ajRIBxFNkVI1AXeX4GAHmmVuZCUsEsWuFUolcwk9tGUidfUTDCUZ3niFyLSQnRVIzNRT
         LeI4Vn2Q9mU2xKWJi8BIuoo6cHRdZwxiI8FAwPtd6DtJE9jeLMmgkivH8M52J2/rTdX5
         xr1vg9flK8po+M5afVRVEa4xKbRwpFrXumeYMl1ftibT57DZSmS96YE3vT2mVUKlSxZ0
         kKXsTDaurEkiqtP+cBPQhEsC5U3hmpoojhsBiO8Gfvg9FB3olCfWD/dgcVRo4bXTHl9h
         TCWA==
X-Forwarded-Encrypted: i=1; AL+hErFG/pfh2xmIUZattXVLqfc8YSC3qspZDV9D9kSMpyUDjy5rVhl/B40FukuSbUqHdBy8UdovY1C+Xzh/vjxw@vger.kernel.org
X-Gm-Message-State: AB4q+uFJvLXiOrVxmJkxHxK+15G4ou7bOwguSHaawFrkG4kbrvr1VCzE
	gD0MTQhfcHOHetK46fCpLnJG/fTrESnBUjaIdb8IIg/Res7APUzoIBkRFwbJGoGDb3QmQc2r2ML
	bTJBXBu5fcrr7Le+F3BMMMGdByIAOfAjpig02Rci9WQ5tBIcTFyDDirbKahytH+L+zNJR
X-Gm-Gg: AZFdTZfhKjgZtb6ZrpS092d7z+I/quz/xxVMEMPHVZ2Ao+GAMlzaadb/wiyhaewGaC9
	EcO8/gmToYV0t6qhk4Xdo1h+44+vqz17dvd379FTF0GIF1zNt9SLMCnw6QOcwtkgiuBAkg3FcW/
	igNVH7xuwZTnniPDavfWHU03vgKdZeJNRFtNEStHTv9BkUvtRsjK7bXkJSwQdHL1EK7tPF77xO7
	f2jC+4f0hJSO+zLj3KB9Y/CQcj2x3W1A7++dH+R3tvEtwfDz6MAunro8tzKKCsJNlFCuD1cbmLR
	ahSrw7IfQQHaEBuHmGhm8GVAlOXOhXs80xqPtp2Aekw1Ck2Jigjd7bVXaEOoApKfht2ND9wpxYM
	BaiLc7+de2HvQRzNyoHZnijqA4j28G6xBnMZfedt7SgRSOy43dqXwc02OgtS4ioRoSAU6e1TdqM
	koIV4HxHcsy5xja3Jo/UNsGgHDpmLD+6BOyviHwxUNTaM=
X-Received: by 2002:a05:7300:190c:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-389f61ee98fmr4166652eec.1.1797148530330;
        Sat, 12 Dec 2026 23:55:30 -0800 (PST)
X-Received: by 2002:a05:7300:190c:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-389f61ee98fmr4166594eec.1.1797148529636;
        Sat, 12 Dec 2026 23:55:29 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:29 -0800 (PST)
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
Subject: [PATCH 07/14] arm64: dts: qcom: lemans: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:34 +0800
Message-ID: <20261213075441.37369-8-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: FA5lHAPcsYTe3tUHbA2r0TNkeKkopTck
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX1IbG9iua9d07
 T/DJyC1abjxPCJgv9VfjT9K9V4Nm39UDZApcgc/rb1e7MN1khrcZ4ZCyTGB7ErD0X6MWwzHS+p7
 TkszEMuxTyFKYQp87IiA/1+ItJBY/zr6AeQDVAsKFO737kUbW5TITH8H6cbZPKpSE10oSnIT0yF
 tyazirk/nHk/o3NkdGb23X+zEG/o5FB5sEPEVqQFfE7WWX9/7Csu2jwkMMyXp8SeTkml6TriFOm
 +I4leGJkrdP/AzHL8rM7REGftRZIk95pUP0qYG1EU2WgWhzNp56h2BXtfekxaKFKAzP/SLSjiMo
 kAuH/FZo1fwfuT7dTwgtUFYZDvf63EkIVClBmMwYoSfzDv5gjKvbhrpU9i/1FnvPna0spvvERQv
 7iaD1vMwqG/xpWGTR4NGuNwoGDYgGtMI8ukrG1/5XBsKQAyPuM4fNjhb5DAEJ2z9Zu7UB5QtN+1
 8Mu5m9vAUVpp/5n826g==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1e4f72 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX4Y/jc+jsPVEy
 2m9NDATH70JL9Y0HOZrkjutNxVEf1LrIOVpFQYkdprFuxj8R5+90WrS1wzVaeGD+VPgVhLNKNso
 gC7WBm3YITO1UJZ73/QJtMcTnsKcNqQ=
X-Proofpoint-ORIG-GUID: FA5lHAPcsYTe3tUHbA2r0TNkeKkopTck
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: f7b01bfb4b47 ("arm64: qcom: sa8775p: Add ADSP and CDSP0 fastrpc nodes")
Fixes: df54dcb34ff2 ("arm64: dts: qcom: sa8775p: add ADSP, CDSP and GPDSP nodes")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..177b5630a486 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -4545,9 +4545,9 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x214b 0x04a0>,
 							 <&apps_smmu 0x218b 0x0400>;
 						dma-coherent;
@@ -4668,25 +4668,25 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x294b 0x04a0>,
 							 <&apps_smmu 0x298b 0x0400>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x294c 0x04a0>,
 							 <&apps_smmu 0x298c 0x0400>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x294d 0x04a0>,
 							 <&apps_smmu 0x298d 0x0400>;
 						dma-coherent;
-- 
2.43.0

