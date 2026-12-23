Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004659;
	b=OU1bngNH8MS5h1frhXsXU3xnVNhNMlEm2QuVUY+nRmTOyum71HVSHz0SrNGmP9HjrDfB
	 l00cR22clsCCfi2+2+cyX8dtjwBpRqZOrBtCEws6SIPGTepWnhicbz9fwTbX87hkzhRXc
	 NZNYA4MCoqAErp0C8HVCgBqXEU3M3dQRdPkQ653aUcStGMhu8IEhRZmKYQjQaBq40J8bo
	 VFp23tWsEUuZ9jCuKPvvivcYcpTikM0F7psM4YvqdLXLtokDZD9mCOoxNIJHBv7j0kc4E
	 rxNJhU+WDcm+khYYf6lxrbi+p9nNnL2GQ1iirvJkJlSmLNoUdEyW+CnL6M1Be2/9Pzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3NHB4Myu0mVRfMvk2lWT9M34nyFkj7od4D4fCdWeAas=;
	b=NRkoO70wCD6btgL21JQhdYMnUFIa7pfvb3aaNFs4SDIW5jQ2TOF6Yo3oHFPa3G7gcJMD
	 nkH59YnTKbG5vQ7GJJad421oLM0FLapN+O/nIu/xWzLcTtr37IEhStT0QBDp6umsoNcBD
	 61kyw4SXt8zWsnTIHafdACG0pEyn+yC1X5oxKNTOFtUHfEY1F37sBiTJT4eMpQt9ahgjS
	 GZrETIZaabpwXxvyp7fwtH2PPQ1cQVDDW2uPebKR3oUZ9u5dbtvj8NwMM9Lk3XyJ+umNQ
	 1+LwU4gQXIoAljQ+SZdLegm0P8i3tXRf6/vgeDCmymjvENzKxR2oPEBa1JPSixpUaKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=haizoCUh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOgfqZON;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A386606A339
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A386606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=haizoCUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOgfqZON
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41TTr507244
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3NHB4Myu0mVRfMvk2lWT9M34nyFkj7od4D4fCdWeAas=; b=haizoCUhZn8i/p7h
	x42/RIh9N9xZxq2oHXrvlXARnylnHWU/1h2e031M8K+wBAosSv6bt4Lh0Lr1Q7zo
	7CkugaerW0s54+km5tObKAl9wIHYc4/38h9QmdqYf8D4Q3HSloOAlc3G4K/BFswJ
	r5kc2GqxsLswUr5Hdmig+ohTHVncYEYHKywarZ+Fv3lohL477Oo41Ve7SVVZNBVO
	PdsWQY8lpBo1ILCQdoYEP0oNsbpN/Xw0Qi9lKPaBebSscO17FbiW+lRdSVXfLDav
	CPJBKDcE6/0sZVImUWZrWNEbiieGwc+v1+H0p1QsHPnXS4JzTnB0/fw04jikm5vU
	BXSbXA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc43rt2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:18 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38abcd4209eso2440007eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004657; x=1798609457; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3NHB4Myu0mVRfMvk2lWT9M34nyFkj7od4D4fCdWeAas=;
        b=DOgfqZONM3Y7vTsLhVZVzRxI5Fib3h9MeJnMM212+V0/4dgkvnr+RxWT2Tg3O41uIv
         4+i4Vcg27OXUIbDclOfGmjwPhNAtONZAdrWgl/YSRVS2dC2hxumOJkCKvjpJ8T+IyMby
         DVMD/em3saYpLmsBE3upUUJUndfxNnciyNNd1SG3GFNqLnWIjfj+S0CRB+bsZG041kuB
         r6EGUc8tlz0jRJNbGWI8WhhOCiDahUXDbwGMS5Jeepwu++RknRxhzIkN/IFQm9KRxozv
         TWnyiXjRc1LjV96ZQYvdkfcUaXnbfWNYWI4DZqkUcGUg7iTgGD0B+/ithJO+nCTAytpJ
         NIQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004657; x=1798609457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3NHB4Myu0mVRfMvk2lWT9M34nyFkj7od4D4fCdWeAas=;
        b=YMldyMoKH2hQROsCM1JSNQUQVVgB8fj49wBQKtcwG02kzevNkESBjoRPQ2/hehsGDL
         1TDGoZOdPvik9z46SNtKsdj6vkl2Fo1sFmEHWpNS3qAqD+y+LQbyWDdZYCBIhxwBQizb
         uNkgaCJKTKZE916s48xfu/EfiYYvCrQVJm/f70QrrtAqN+TNyAYGWXrasXF2YYx0InKb
         P3jGMsI4ss+XAWOMA6zwlplTXD3feWrD/nHbipGwlygrn9jw4F/ar5xYOm8ApMMsFNYV
         iKl/v9eaeV1FtFxKRXKYWNrA8Cr36CLYj6PaEjgs+4NmKX9XkCjDMIJ7JgdQKwqZIMtJ
         uWCQ==
X-Gm-Message-State: AB4q+uEUBZkpYTnpntVV3FuaiBkS+Uh2B+7xNnr4AYfRduZ8NZjC8iQi
	vdQ4VBZSkfeDixkx12Z8xEyLIfdvctibXuzV5Ry4ZcNpm+veMZ3kwLiC3sYeKGk6IMRmaNFyhWt
	O4/2u5bo7kbW8ItcW4RH3/vir/6t1oTkFKwjMhVUTAWyd84ZNSrsyLTK5X2s1J+1Tw0iw
X-Gm-Gg: AZFdTZfIF69i5iFBnESTJmCFl5GAbolrMwRNvDpK1qUFc5PJ6Fx4J4Da6KJeNxS+/vg
	QEgLnZVp4550L7Oi6L0O8K7NFnRyQoyf6M0k4JIKTI/2FbuhkNJ6NKgqJGUP4kbOLVJBrW2hd5B
	5UFioISHhiu2G0aTGVVekSwtqgZPpfQ4sprLskMaul6Iqdeihx4o1Nv3ULRfiJgmtDggOWAZtSd
	0na7iFWTv/z0EB7nWHqxS+3GGSPNF2NJBy4qxZBoxuGiZYYXE5DfJFKxYo1jQ0ISRpaFVeLC1Ff
	RRuZQ5q5YRXpmoBTl8QOgb00m1Tb2P2Qxgq9vK8ym9rpvq9ASvEUYUiVVlSxbJVwUssJGs0l3eB
	7DiPkVd8jGjCMzDYjnRY14dEly1V8xm+LMO/DUmu9wyHva5kdkEfACR7DmEnnWg9PtUSKd7e6o7
	HvYfu6cfkMCWVMLHA3hzU=
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr6581574eec.2.1798004657069;
        Tue, 22 Dec 2026 21:44:17 -0800 (PST)
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr6581546eec.2.1798004656540;
        Tue, 22 Dec 2026 21:44:16 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:44:16 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:06 +0530
Subject: [PATCH 21/22] arm64: dts: qcom: hawi: Use per-data-rate PCIe OPP
 entries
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
Message-Id: <20261223-qcom_pcie_opp-v1-21-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=3570;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=VhfGM58pdmKAUw7aJ/nv79guNCxZ5nHmCk53thDdy8w=;
 b=JhZoIXluig8U/G+ClOHmQi0IBh9qpzXP3+pFC6pzZrDVxK7p68bRzYRly19vebhVCquO2YGV9
 Y8DP0nysQn7A4Ey9SFtZHBOJQmUg3mOcZWnoz9KdWkpVfeRBHtrr/8t
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: tygLbSFwTsQ9u4JUF9-G3zn0yFgvdYpa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX3H3Hcn8+fE+T
 /Mod/poNTzrfThwmCFBydKMaL9XMUdy9Z/OA3gKcIDPxg15K0kgLdR+ttF2EfUVcVZF3tRLEmTn
 PJ/jwGJXUas2y6ZFGdb6qvE47UbXWFiBhtO97UQs2h5bsu09MTfvDyTvVX9wV38mKHyIhM/QaZE
 ee4fUbJDbbYZpHEJJk2vmmB19WjIeNY+0ud/FZCKQclPEN9SI3Ig2zuHeobTbJ4tDNklqtU0apj
 Vgb/RM1PG/ilMeLPHSrykdQ+gnTu6Y6Qb6Y6zVAEk/J7Uay/KaM47f2SfK5YVNtKVBhiiQbI/Eh
 X8UfSdFdVtjQHCdtmjHh8CzdxXhIMy4L1BKM+z3q5B6eYGCKLw2jcYo6sH4YSH1qbEZtiU1ZfKH
 qFJGB6Gi+LhLpWAK3F8aF4X3amcr25AnAq2ck2cnfXBGDXFgZoWuG3F5N7rRweyDqQXiVi5IpO+
 VfaCDKLYkdHU+QtMACA==
X-Proofpoint-ORIG-GUID: tygLbSFwTsQ9u4JUF9-G3zn0yFgvdYpa
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b5fb2 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qQkGquXN9PvF_GGjQ98A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX5OOa2SsGjDrT
 vQtLepaMEgVONLZQFDe1gk8XSFf0IUjDKrRXybsgL8suLUn0jb6h+Ek5Wyu0Ptqs25fKxd31O3U
 wT/9yBJ02ZMKlfHmdQe9Yl9eIC7Edyk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Split the shared PCIe OPP entries on Hawi so that each link speed and
width has its own entry, with opp-level set to the PCIe data rate.

This allows the driver to look up the entry by data rate and apply the
power domain performance state for each speed. The voted performance
states are unchanged.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 59 ++++++++++++++++++++++++--------------
 1 file changed, 38 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 6b0a0ff0faa4..9e4c6cb245ca 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -2982,39 +2982,52 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie0_opp_table: opp-table {
 				compatible = "operating-points-v2";
 
-				/* 2.5 GT/s */
-				opp-2500000 {
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
 					opp-hz = /bits/ 64 <2500000>;
 					required-opps = <&rpmhpd_opp_low_svs_d1>;
 					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
 				};
 
-				/* 5.0 GT/s */
-				opp-5000000 {
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_low_svs_d1>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
 				};
 
-				/* 8.0 GT/s */
-				opp-8000000 {
-					opp-hz = /bits/ 64 <8000000>;
-					required-opps = <&rpmhpd_opp_low_svs>;
-					opp-peak-kBps = <984500 1>;
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs_d1>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
 				};
 
-				/* 10 GT/s */
-				opp-10000000 {
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
 					opp-hz = /bits/ 64 <10000000>;
 					required-opps = <&rpmhpd_opp_low_svs_d1>;
 					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
 				};
 
-				/* 16 GT/s */
-				opp-16000000 {
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
 					opp-hz = /bits/ 64 <16000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
 				};
 			};
 
@@ -3164,32 +3177,36 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie1_opp_table: opp-table {
 				compatible = "operating-points-v2";
 
-				/* 2.5 GT/s */
-				opp-2500000 {
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
 					opp-hz = /bits/ 64 <2500000>;
 					required-opps = <&rpmhpd_opp_low_svs_d1>;
 					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
 				};
 
-				/* 5.0 GT/s */
-				opp-5000000 {
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_low_svs_d1>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
 				};
 
-				/* 8.0 GT/s */
-				opp-8000000 {
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
 					opp-hz = /bits/ 64 <8000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
 				};
 
-				/* 16 GT/s */
-				opp-16000000 {
+				/* 16.0 GT/s x1 */
+				opp-16000000-4 {
 					opp-hz = /bits/ 64 <16000000>;
 					required-opps = <&rpmhpd_opp_svs>;
 					opp-peak-kBps = <1969000 1>;
+					opp-level = <4>;
 				};
 			};
 

-- 
2.34.1

