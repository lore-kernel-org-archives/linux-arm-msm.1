Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004662;
	b=jPFFFX/Uw6WDjCWacpDzJSeY4bTVU6BBP/LCUk1BglsfWd05ZYmVQDKQKWPGExYpTtHg
	 Ho5MEoDE4ZBnB/56Djz9D4eCuI5QB0zfEvCKA2Ctcyl6iDrx8BSo11oQbUk5ikqORSPtx
	 vimTaliMa+tDNO2wUge9ZyIDfXdxTeOi1HlC9qzrtgVFdhG41axJDHmyE86/6fwZCtfWp
	 ANtJgE1CZPP0XyLEl4B5UanTseTO87RKkP/Umz6lBIWMm5y5aPqEXZMPiHnlyfD9YdNQQ
	 fpdqOmLkUzrVFSO1tuvpybD5pvdB70wazhvw/NyuEPl5O0YFSrhDgCpKYjK+KJThHnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FRKzG9bwXyKGuKZgWU0jMLT/OJCpwCYdjGfSctxfl2E=;
	b=RhO7JmMa/0R7s3AZgR9by7+ttxYex0CKSVI5dbxjP9xQEWKg4sC4LjX0+lEsyKX90igL
	 +iRmrgGu+mHDP0/0twG0YVp5bXc91n9RWwnF1XuBFaKJrBIlLDYZN/VrWHP7POzFs7BNq
	 joD/clCNVBxZu1wC+GMhkFWUcVfcuxxQiId3GNyCqjuaRjlF5+trlgED28LhnbYb/qRmy
	 6tqS0rvNFa2y8f3tzBYW/GJ5aURCTWsWIVrOONCzrGW784aI+cn08BpJmJJPlVuyl8GbO
	 8mGAPHGM1V1W0PiDqdkXgqe/i/pjFayxaKN+QN2KG47igbHwYZsLt1PT8yssKntfODA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lzAQIayQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1HnTZd4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474F0606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 474F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lzAQIayQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1HnTZd4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Hq2298343
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FRKzG9bwXyKGuKZgWU0jMLT/OJCpwCYdjGfSctxfl2E=; b=lzAQIayQCKGoTbOK
	U5lEHavFacwVVzsuEqTA5HMThGMrXAm5mxEXdN6Sc4HvKT8VB6QTH5enkEJm6nkJ
	KnDYL18fdImb8PQHPDgcPnBh6d7uGG08+/VUXB7iJbzuqmtzQ+WyentO4iyUvR5B
	1ooru/WuzvlAymLke1kOT/Yi1Q/yeHqQBUlWQEglGEoumFCK258wTJbqu0Hivpsc
	Y38YejFK8kuajRz3Xej0HTugBNdT9uZOzoxF3R4nNEOs4jchFBa9ppuwO7PqLl0o
	hQnXMgkTgIOLgKkYBQYn5bXX7LIBrzplWznhrdIynj+zqa5algS2XaOWch/Ijy5u
	klj9vA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30becn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:44:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso2806796eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004661; x=1798609461; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FRKzG9bwXyKGuKZgWU0jMLT/OJCpwCYdjGfSctxfl2E=;
        b=R1HnTZd4maBi1hslz0gjZsur2G8hTYomVXjuxP2pX6Fe2GlmZesxxbTx6nUYZ96uJ/
         1ACxgC3k2id3OQiF+dimHd3D+Df1OdeJ61f4bn5O3CbkR5k1pVd+mq7T+SfAHLqBb/Wt
         G9WKrbE8odzyTsNejaOgoDOVB2RcNnHGxSaTalP5aiFSRgLwHZHNA+fK/5kUaAqkDN2s
         +tZERkmcpBB60pI95269zSfTFhINtvIJS8TRbGSjZpH07oDGg6+y1/IvirOmZdBsjK5a
         NHBlHrGSqYVSzRD5AqpnamGT9y7pepMLYlzyiNtrbGmfx9D8qm5kWVNgJ2B0JB2Gz2Fc
         ogzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004661; x=1798609461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FRKzG9bwXyKGuKZgWU0jMLT/OJCpwCYdjGfSctxfl2E=;
        b=pwxAX5ZpkZ3fiJf3783KcaozjboDELVVeQvJgKqj43M3Oqs2fJ92FVvxKq743j5I1j
         wXvcrUnivT8ARpB1QJEYuuX7AS2P2e9deDX9pAwZhGf1eB0f1jPn4MaoQh24hyCtmM9N
         dj/gjrNlm989vsK5SwYIuVRnmaO6MEGBQ2pUFHVOVS3SohhqxuaiQvnKY7BI/qlASy6y
         eEABa9G6OWpBjL+X33rbaoU63OUovLmcvyIndCeLqwa6jRothoqQNLnHgE54Gh97uYXb
         wqxUxTNjzrmb2vKPlTLGyqg2puRlfaP7hxDEafmHWDq2OKfehiGtxd1MbNKjjd1NmU8N
         PDkQ==
X-Gm-Message-State: AB4q+uE3I1tx9BwjWbtj2HwMsdpREs2Gg5LkB56nmg3x4el7UZEsJYUn
	E6JjuifxDkLeNvl2WfbMIocxjT4vegM1I38wLq8cL5fGSPWAmD5Jstw2qkhE0Pli9YOyoBruwua
	Ggnx9yUdsQA8lJ+yo+O18D+lh3kTiYgEb1WTmJvvLyNIASIxTmdTXD7HL7e4YYup+0cY6
X-Gm-Gg: AZFdTZfJmLD6ppN5EqSap8cDKqwYe/D7dP3u79bkbhJSsedCahhAuHMM7+8cszbriBx
	TppttN5BOCWwUspoT3GRJsaBUCF1rtmr2I2ao0uDn0pkY8Cdt4sBJixUugOcg+vfFixdjSgKjrO
	WEhqRZiA6ZWTnx3z+hgxx/+JEAEGw0smnB9lgLqtfxRXVzIfdJligGXZNZ97xFyV2JSIJ51m4sx
	8hPlYN7zW2IeSLfh+xgDtBuyKTSFc4lh69Wnrn0ZRUw36adRWfvxN0hzu83gk6gxcFRYSbwDPwT
	r9SBebkCkx3VXuLCeoHFOPCJCb/3O7hCVNZq4JXPv4/rPNscg8Se1/iOgaEzcwogb0Cz+aLK2gr
	9MlN/2ua3+WzRjmLS1VIkytESivR+N/x8H1k8JnHO8VUTdVOiHInhZBffIBFbmwxIrtNh8wocx/
	NecXTpJ3Bjg1UzdagiecU=
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr5831728eec.4.1798004660824;
        Tue, 22 Dec 2026 21:44:20 -0800 (PST)
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr5831705eec.4.1798004660331;
        Tue, 22 Dec 2026 21:44:20 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:44:20 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:07 +0530
Subject: [PATCH 22/22] arm64: dts: qcom: purwa: Use x4 PCIe3 OPP table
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
Message-Id: <20261223-qcom_pcie_opp-v1-22-972210baf487@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=3263;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=4Y2dZO/+/hCF4EVVTCw2S52Ym9/ApYDXBvTRi22Rc4A=;
 b=6mJ/Y+HN2ZH6CeO03rcBbFjD37Mfa65ZBHBF6m8nsajoE5smFkEbuS8WVrS2OTtWA17y9guWz
 agH3VZmpxUyDkXCNh/R28794eDTPgChLCbA4Wdu9VgBEtfKkQyyjh0o
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: AWcHCmnCcbrgscXzUJ1eatldBEviVY7b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX+uZVu24CbEn3
 eaOQwJQLjexHM2/avUhkEght4k29gsS9AWhKMIRFOLNLRtNhHdRkfSahDdvzJWMcrlManrDwulb
 F90XnRkIYl1A2L6vwCtqXJB83ITajCQ=
X-Proofpoint-GUID: AWcHCmnCcbrgscXzUJ1eatldBEviVY7b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX5/fV7dmk3tQh
 NxR+z/0lFE+KXR05Y9LpzgNTbCOC/NSY1dR79mMHJ91cslam8B74DIyzFf120+DklNSf3WvCAS5
 2vUwCnNrygZ/I13/Ex9I3Is9eWbNRK8nQriwJk8f1+Z7dwTVeq9P8mlQfXWFaaCwNDYdKTd2F4t
 iPfafUD1LPC+M9yZOPqx+bylfNy1YOwqgEW16xSd624L6tuL0dbAcpSwxHY09mT0QgfuQQWlRpZ
 BKMo1H+gVQ8WWu/8LNhRfz+xIDYec5AvfqjNyPH7yhvZinLZC9eFOxxoJqJTI8bi2KfgEcqW20y
 DW/Vy0L232L26IaeAh/7hO2zKJcWBXkL+c7YyhCbi+PIqrgk7mZDw21LvdPojGzwZuZt4CdHtco
 3DPoWQ369AYDD3t2JST43NUi6SSn4jW7pNic1JZiCzqdspZDgbvzU1YOvBOheVQg73XznNNd3Xo
 RMI5tCSsSJ4dXNIsxHg==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b5fb5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=qQkGquXN9PvF_GGjQ98A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

PCIe3 has four lanes on Purwa, so replace the OPP table inherited from
Hamoa with an x4 one.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/purwa.dtsi | 101 ++++++++++++++++++++++++++++++++++++
 1 file changed, 101 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/purwa.dtsi b/arch/arm64/boot/dts/qcom/purwa.dtsi
index 4348dd3d1dc5..4e76383fab58 100644
--- a/arch/arm64/boot/dts/qcom/purwa.dtsi
+++ b/arch/arm64/boot/dts/qcom/purwa.dtsi
@@ -22,6 +22,7 @@
 /delete-node/ &gpu_opp_table;
 /delete-node/ &gpu_speed_bin;
 /delete-node/ &iris_opp_table;
+/delete-node/ &pcie3_opp_table;
 /delete-node/ &pcie3_phy;
 /delete-node/ &thermal_aoss3;
 /delete-node/ &thermal_cpu2_0_btm;
@@ -218,6 +219,106 @@ opp-500000000 {
 /* PCIe3 has half the lanes compared to X1E80100 */
 &pcie3 {
 	num-lanes = <4>;
+
+	pcie3_opp_table: opp-table {
+		compatible = "operating-points-v2";
+
+		/* 2.5 GT/s x1 */
+		opp-2500000-1 {
+			opp-hz = /bits/ 64 <2500000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <250000 1>;
+			opp-level = <1>;
+		};
+
+		/* 2.5 GT/s x2 */
+		opp-5000000-1 {
+			opp-hz = /bits/ 64 <5000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <500000 1>;
+			opp-level = <1>;
+		};
+
+		/* 2.5 GT/s x4 */
+		opp-10000000-1 {
+			opp-hz = /bits/ 64 <10000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <1000000 1>;
+			opp-level = <1>;
+		};
+
+		/* 5.0 GT/s x1 */
+		opp-5000000-2 {
+			opp-hz = /bits/ 64 <5000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <500000 1>;
+			opp-level = <2>;
+		};
+
+		/* 5.0 GT/s x2 */
+		opp-10000000-2 {
+			opp-hz = /bits/ 64 <10000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <1000000 1>;
+			opp-level = <2>;
+		};
+
+		/* 5.0 GT/s x4 */
+		opp-20000000-2 {
+			opp-hz = /bits/ 64 <20000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <2000000 1>;
+			opp-level = <2>;
+		};
+
+		/* 8.0 GT/s x1 */
+		opp-8000000-3 {
+			opp-hz = /bits/ 64 <8000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <984500 1>;
+			opp-level = <3>;
+		};
+
+		/* 8.0 GT/s x2 */
+		opp-16000000-3 {
+			opp-hz = /bits/ 64 <16000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <1969000 1>;
+			opp-level = <3>;
+		};
+
+		/* 8.0 GT/s x4 */
+		opp-32000000-3 {
+			opp-hz = /bits/ 64 <32000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <3938000 1>;
+			opp-level = <3>;
+		};
+
+		/* 16.0 GT/s x1 */
+		opp-16000000-4 {
+			opp-hz = /bits/ 64 <16000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <1969000 1>;
+			opp-level = <4>;
+		};
+
+		/* 16.0 GT/s x2 */
+		opp-32000000-4 {
+			opp-hz = /bits/ 64 <32000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <3938000 1>;
+			opp-level = <4>;
+		};
+
+		/* 16.0 GT/s x4 */
+		opp-64000000-4 {
+			opp-hz = /bits/ 64 <64000000>;
+			required-opps = <&rpmhpd_opp_low_svs>;
+			opp-peak-kBps = <7876000 1>;
+			opp-level = <4>;
+		};
+	};
 };
 
 &pcie6a_phy {

-- 
2.34.1

