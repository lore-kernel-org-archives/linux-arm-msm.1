Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004631;
	b=DhwRc5/TZwcuU4BFlfmTqmfbUlyf8JchCW6x0VnQ4Ic234CxJmsNhD+OjsFkINQDyhU2
	 CDqpOzXLa8U7zhvu3McC6vxv7Ei1/DcPBkCRzzJMvSXp1tCP7+M87in/g53qKZ2r3am1d
	 iscZ5bkuYyVqvG0Z57zSmK9irZ0mEYxAHkrqvKBXw3THBqerbeGcfKbQjI5yFh46A+XCX
	 TiFna02v7wsDVi1+BE2zrDe1jZ67bwyWsu1VPBqmkeWtWPjEqOACJw+PNuen0KCTsIb8m
	 rQp+eWjMhm7qWrrg1J8xXueGtBNPy8VYxYNThTGQmfBjb5IZvgDG4+X6vIgENj4l20Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004631;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DMj2O9dPlAdLi14FAsoUZKWoTJhdl54LLr8zvGIx2IA=;
	b=nBp+1vkSZEk2EUiAvOIRACfXABYCVQf4vjKtIabJFv9EVxCpvWRhc9V0JjZgEEKPc7lt
	 CdwZ1EcgwgAMMb2kVJkNeIc7zkB327SMvDznR9Ig8werxNz7IDiyRqJR4MiuIXLmN7HAt
	 KUb0EVITtRcgBnPNM9idS9GpbXRz/mEXl8oPibNVRscMfIjbZFNJ63IYGzLXFQtNGMEpR
	 oBKQ/7hAaHc+SPLiSvZLGtK0TVZtXVg+eoPxztplTMC7ERUMISjHt2cA3aIWutK9C6ulV
	 sBEw7RcYPiOZAsTk/sqwtLzsYpukjB+ZpGaTsu17nMMjgzix4btsXfKWwypOQOp3aKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AEeOubpQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZQgc4Td;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A065C606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A065C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AEeOubpQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZQgc4Td
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41MwO4190636
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DMj2O9dPlAdLi14FAsoUZKWoTJhdl54LLr8zvGIx2IA=; b=AEeOubpQF9vIVpDf
	XsZ9fwn20Q3ITmUnYHofmMBtFQaAJa2/NYQfqnFTzLtxP7o2dQbExCwAHw9nn92H
	UDFPyJUhberPOQ2i7DBqYitCfjWtPureAK8jkmaaYPC5dGydhEbnOtodVvBzD01R
	NJXOJ9YPNyOdWDPHYm586h7RjnxbXW1ox7z9BzWxSVKrV/sz1BFv/cxggQ3ha/h5
	5UdRMdSv7Ek0g6EhaHs9g8B/axKdEVggqEcie1UNQq2VTYL3btdKYHGP9QLqZt21
	5VoQxVHWhUSeiVPTooFsJ5F2FAE+dzsoRwyNsM7lDFzn3i730L6RNf6mSWVF9n/3
	i6SDqQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqy53hs34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:49 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3425098ae4bso2357616eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004629; x=1798609429; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMj2O9dPlAdLi14FAsoUZKWoTJhdl54LLr8zvGIx2IA=;
        b=SZQgc4Td0qs9vqLNzwwSEu3zhMn8VKsJ71+MF5259yOppJmD+IBLHDvVs7j5XnLyiG
         sqas3K9hM7GloozSjMAWNsM3AEhKEJ8aaJrgY1h6NqZZGDEerVRDQTHQDjuvmkN9GNyQ
         2gt5MtHG3dgvXeplAabHXES294OmbCtZSciEMoKPANckzUP2y6tR39AuB+LUAdmXxAX7
         EhWt4WwOtCrEoYhtPDJWHmbNl41lVnyb/gbgvik9KLXGDiZGhUHDKhrCjP6CNb8wieJv
         DHrT1/nLF1XUrIpjzG5WmruUFgw8TvzvJ9pSnB0rXbNbHLkx19SLCro/yQ8QflfTbYZl
         OGYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004629; x=1798609429;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DMj2O9dPlAdLi14FAsoUZKWoTJhdl54LLr8zvGIx2IA=;
        b=kUQ0JyRbqxDqhR6hYvlpM6X63JcwCOpx2M//AtNKSRsMVIYGbIyeWsWdShYB9l3c4S
         E8viI/v938ajgGqYAQVouA/KnFTnn8VfFvCTeTvuq/0l2p1EjIVzXNEVSZHmDAdONVJA
         f+YgXjqDD6xf/FPUJIR3OWxt9m8gj4CBbK6xSNKWEj9vnTCAALctrwIpOKbguPZ3MvL+
         yP4pc9R9SC5jqwbnXMmnZ1ruA+CjASzr/C/lhyjr077X8VNile1TfKcaoAdEAMuzLq1m
         bPq/vV2wuYZGS1qZzfhouwQbOT4xoLnKcPUX/WOlfKlsGakwDdJ4EsQJXXGKHHT/wAz6
         iCbA==
X-Gm-Message-State: AB4q+uGBVBX3Hq5GyQc1sw59X3rnmHEFB6q+Srsy6LF8MYI1FDVZ+dq3
	Lu0TohMv6p8eianTaoCb7PGZJIHeKg02hX7XtPMH97Dnm+N5DOvNO5KDvNosPpM6a/MyfE1PWw/
	VvGfgZx+ZoiYNguc12ejAA0XixdFbV+5vAS6eCVYNIFqnD8Hx7eFdDBlPz/qi81K0q/kL
X-Gm-Gg: AZFdTZeecgTZf7glQcyxeN9tnoTXGZvGnXOhyUScEDpQZDzUKYWQkdIrXJ6fRQr46Nh
	yvbOVt81pe3rCQzn5ZoqLcwRqQ1oj8NjcDG2VVWjLzsn64aoNFqicIL7I91USL1hJlwdUvp6Zjy
	AvosuHrGbyv/MlW4ps5ABt8Y4wOZICmvQLR7oG7tdc+xq68h2Dm3Jtz8KFOyyjpKYy7ZKVaZ5fJ
	0xTptj2oG700uu6BEP4PdosBVQrg9XZJdIgj9lj4SUVda8iXYY/8vtqLvQ8WQVoQjC21DsQEm9z
	k7+7nRRe5L7VJo0mKePbzg0k2G+HIEtInHdsHJ8gYeTj6y03oU7sraJC/RsRQCIIkKAuZ6aPVCa
	FQAgnCwX856pUasA6T/RKlqKCDKIKRZtI/e5+1h3mpZKCUCOtRa0+u90pXr5GiS3ujSjE321Tcy
	LwJeCtLihEFzEUOorQ3qk=
X-Received: by 2002:a05:7300:a199:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38b27addb65mr6869912eec.15.1798004629171;
        Tue, 22 Dec 2026 21:43:49 -0800 (PST)
X-Received: by 2002:a05:7300:a199:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38b27addb65mr6869876eec.15.1798004628564;
        Tue, 22 Dec 2026 21:43:48 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:48 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:59 +0530
Subject: [PATCH 14/22] arm64: dts: qcom: kaanapali: Use per-data-rate PCIe
 OPP entries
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
Message-Id: <20261223-qcom_pcie_opp-v1-14-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=2348;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=MeyjmY2MgxnNvTmWrwL3SjVn0YsbIc5DYpR4Bh93Sqw=;
 b=CtEFk0PTHWx410Yca69gUHHGMltc+conzl9hJIm1+dsZFywVOkulg8TB+CYra44XiB5doOmGm
 kLN4Mh+VPmeCeKMgTN6ijF0x2G7BeCnm5njaX5MhYZ8Q7lSfoBoV5xd
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX5pjPXewdVz8H
 NChtCld1JbI3+OFBf4H5S4FtrVcRJABRKBtspR/cgoPMMpz9WvWkCGOlaNw9hNmGkmPjhzhRCgp
 8XwSr08DzY/QRad0H8j2+bJPiGaHdebAYYyEd2sSohliCl92o43GIuH1lUSa45sDyEep160wvyg
 xVYCk7sIPUKz2VmMRNQMe7iCMrNGaq7MbmP13MpzgQ8Vs0LTCVyuaGfUc6V5C+lpiskwVg2F1dh
 WsaAnmkIuk/X8PE/AHQyS1gk4dkVfJjDCMUN4kk30JAHCI8CNfQ86/FEvKjGjDNZJl6HEW5x+VN
 DYtmvUqMuuCCCZWPe5Yy7nW1uTo77j64olmOx9+SvNfGDOyDAIFAAz+B+LT5rGJ5fc3NQckqo+w
 wXFAHP6AYqdOvt3zsowyA+FIxHlGj6B4+B7hFZ2dopzIakKyfrNZVdZHoxtmpXFUL8qTv3O+4jB
 P5lQZ3eLHMQrvvfnZ8Q==
X-Proofpoint-GUID: ZHuvqcVACLMcsAz07utAXLiCEh8mRolr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXy3DjGsf168Y+
 wrQWmqOn6xiogrWrKGLp6nQGIKC75wdIMe4FaOaLM11D1x5dl3SbcuyG7YUKfTo9hdZf5vlZ8Wp
 rZN6N9xgFTv1GiqnpaY7Xa4GNe2YdTw=
X-Proofpoint-ORIG-GUID: ZHuvqcVACLMcsAz07utAXLiCEh8mRolr
X-Authority-Analysis: v=2.4 cv=Bt8IUoX5 c=1 sm=1 tr=0 ts=6b2b5f95 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=bvY3E1ByFFb03tV5gjAA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Split the shared PCIe OPP entries on Kaanapali so that each link speed
and width has its own entry, with opp-level set to the PCIe data rate.

This allows the driver to look up the entry by data rate and apply the
power domain performance state for each speed. The voted performance
states are unchanged.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 33 +++++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index e48a179d0722..a7ca43ee7346 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -2414,39 +2414,52 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			pcie0_opp_table: opp-table {
 				compatible = "operating-points-v2";
 
-				/* GEN 1 x1 */
-				opp-2500000 {
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
 					opp-hz = /bits/ 64 <2500000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 1 x2 and GEN 2 x1 */
-				opp-5000000 {
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
 					opp-hz = /bits/ 64 <5000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
 				};
 
-				/* GEN 2 x2 */
-				opp-10000000 {
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
 					opp-hz = /bits/ 64 <10000000>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
 				};
 
-				/* GEN 3 x1 */
-				opp-8000000 {
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
 					opp-hz = /bits/ 64 <8000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
 				};
 
-				/* GEN 3 x2 */
-				opp-16000000 {
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
 					opp-hz = /bits/ 64 <16000000>;
 					required-opps = <&rpmhpd_opp_nom>;
 					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
 				};
 			};
 

-- 
2.34.1

