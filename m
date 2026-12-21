Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835562;
	b=Igo5QMyU2ltXLGfYyoFpV18KoeKETQYS5O9z6fxojOu+FdJIRB2fCFDL8teCaDexCaW1
	 pNBLf+L9tB7FayLe1lDl08CdEKHO1OLjJ+qY0+qelp4lDSUiUuCmcnzAFm54KMXqjjxWf
	 zdclcMwB514Rgwg6aDDrOkyLbNw0fk3CW3EzEnuhc/m+0Ozu8WWuuIvZnjmsBk86flDja
	 lh2CrtFagETlcJ7tt/FphlRb8bTiGy/rxkLmrV/PKZbOPHWT64tUX1lFywR55iTNjlHWt
	 AasuLQHrgPdAx40bbbNBSbnJI8cctkVPOauO6EFZYKPo076koqLBXCZ5bLQqNdk7q/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
	b=VySpuzjBzp8Iv7IgrTIBmjQxwzQXs2mIfY4QBt4KNb+j31p0JWdQHChbO11p2b2sy3w/
	 zmUtWmSznZobaBjly3jHPA2bkGRTCCnc2sspLMmYDsv8033KNu44jsTXgIC/142DI06wz
	 i9dP4On+U+9gOBukgzGEtUrx4vr9oegiSrxiiMsASGE7hAonjLcD7Y7U10SpUnb17UAgu
	 fdiBRifGgIxy79oRC+BltiP5Xytr7CnhtVtLcdwnubS3wQyIXnW6Eu9qKaIbI2uVHsrue
	 1hYpwc/7AKoJYkiaTpj0rIzTmizguGlEwEM7UrM5avhDg5OqbV7EiipbqXK+Rv4ocqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNAzAvAK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0mDEJSN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C389606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C389606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNAzAvAK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0mDEJSN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4avld3666569
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:46:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=; b=nNAzAvAK/saXB9KK
	LLjlx+u+WqFFrQZVeQjm+mb+CknKzfgVS/Hegyq9atggsJRg7AD2NkXvRfzdE0hB
	iSfpP6eE2JMpa/BtmOkw0pjqYpIwG8m6uefEWFgN7qAphG+1jNsghzCr4utkEeRF
	JIXs3xL46/8gvihno4BzCgg+Dq19MeOf1CEXpJDQkWd7a4X+7jFlqDDiEPOFI2OG
	5guNvLyFsbpgUWC0eNqex22CeQfK1X7i1NX7beSTNFLkpLUc0F5dHvIkBxbFG6gX
	yqRHobwy9EC4O0sli+YtrO7wpfmmapl8K1oq2yEK/wP5cozyWTffDQGl/cmIGFSV
	AG15hg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nwbqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:46:00 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so5513856eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835560; x=1798440360; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
        b=Z0mDEJSNnEZjZhT+OdES6XE4uWmvQaMmVEf6Urs5V7F5W4K2d6yKKf6ydMaBZizq03
         mDjTlnh/g1PH6nIchIiaUOWpMyz/7CoaLrUYKCzkQ3VVMnOe0acpkNfGn/yf3/cdULKF
         JflRIYy85MLtxrPL82YJbIbjZzB5bo1p+i+8HXvpNPnPiP4HrYFGWFdG3eHCmteNOrNy
         5UNmGA5lX5iLtuvAZ/79FOt6VHNHPpYCbD5n8875n1OmOI7jEBpGg5ZDkTX2vxE/ewpb
         Flnl6cvHO2VoDP/VgsvbcPwC30FKilSEU8bhPCTlUM+ZbPhThs/2biuc7Sgga3gqh+XU
         YGXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835560; x=1798440360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m4gDeYsq4wfLTn+dE6B2BhEsH7MEe+RC29uRMofjPnw=;
        b=x8AGZBnjME6WU8SwNpwM+vmAx9bRVux/J1CZ3EprLqfe5dxJfDToSvgr8k7O6F8ZKY
         3Hxqtf67rgL/5UJsYsPP6mvykVv4BalniTbUyFgiYgU77uu5I+FBvgHg3zQEswD8Hkn7
         XH7uHc3dGg++xDzlBKQdoGf3YL6fWGJfwx/gf0vCYFZfQtjvVguY8w4jNkNZ2+knBQx5
         bkNr/2012fIJVl1ZgktJ5aKlmTu+Qtte7hamyYxwxXQVnVt7s4eKWrs7RbPMMgn4lCC/
         RTWMnbxyAFB2COeanHGsTTFvj432f/SQfZq+sawPrDJkfP0uUoi7WILyjxY9QHXwlMR/
         md7Q==
X-Forwarded-Encrypted: i=1; AL+hErGKztxegJFNYR5ZLomG0EguiGapTxE9hmRRZ5TiYHMvqfMNm8VXwLaM+qL7aBEphh9VP3yonIf0RGzNKbhF@vger.kernel.org
X-Gm-Message-State: AB4q+uG70BGMIdOCfCeW/gzwwl56yOgWSCgTYKMiDHYxDZlpwhh7Akld
	GCFuPk0MgjJc59C/r0r34C5Gt/mD+/MDIa/DLYGiE06vl9mwGiYKFnRAE+vXNg29xFmUeR32+Ge
	6ZFeGI0tZIy/0IXCLpfMnHYZIke0AmCNXczTziTY22+cekTv0v/NGvyqk6yXPOziwhzAn/i80zx
	GZ
X-Gm-Gg: AZFdTZdI7Hgw1FEggJ9aSi2OrOfaeOHTSkdDV476Xh0QPHsGpOSoMvAl3e/f6Ll2DZN
	Mki78uVWoomWF8JMr+tjPWBrqDFZJGtzoQw1RG1li25bDdFmPiIpYAvh1PXWiQCQxe55lVWOIZr
	zbNqjoq/7N8MhtWgQ1oNu4QamJ9Y8HumeTRebMBdmBnzXxiecSaYswNOF867jbQllW2NluHKL6n
	Ynr9SZT80Rg+i9S+XbqTrxqemj2LPJUXbXcAAn1I6K/gPPsXcQP3DCXhRgtKIW8VohWimJw/VZs
	eVZZBkqjln8Yfcf1DxXA4CPkY8DaByfTUpDINTqCJ5JqSCqgs0USWAPEa9fmli5rd0evJtQTOqg
	3c3UCJHaLyx5iJor7JjESO5JDOJxw7aXYSu/hkDZhNV53+rWtt28UHGhHysb1wrq44Dqc31CMUW
	HyW/BCtqK7K0ifgtEjyKFRI6is1r5PsqeqPsVUfVBdJU0G1dLIV87HWpH2TYj0TINqptRWqfLp+
	VVrQXwUr9ZcWPYmDw==
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9626116eec.20.1797835559632;
        Sun, 20 Dec 2026 22:45:59 -0800 (PST)
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9626076eec.20.1797835559192;
        Sun, 20 Dec 2026 22:45:59 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:58 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:31 +0530
Subject: [PATCH v4 3/3] arm64: dts: qcom: ipq5210: Enable interconnect
 capability to clock controller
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
Message-Id: <20261221-icc-v4-3-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28cb28 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=JR9XVsisKQFD673mhBYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: V3UMZO4wMwkt8h18GtLmUuIEc6Dm3bme
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX7DLtunRhufBe
 JJSyFGuX3i+GYnzkuFARHPsIHSHDeeDjnI1HkcXKKpXDrKYBcetX7x/0zFm3hDUxHArtxrxxSrq
 k+k8PykR+LSRBXF57giSG31a2WnPPsM3bn8+nnELMufMrqbT6NFl4rshzSipr37mfd2fyrxLM9d
 UixnYvbkU6B7zBq3IYBf0qm3BAdDivBnmj/dAyT1igCjkVhRnoqkenVM1vDOJ9JzK84U/cTh22F
 JcXOp9oCFIkyGgCG8jtSmy0FbqGigROor5FTdOIiSEYpK8bZ36ioCRvXw3Mkr5fFYYe0svyClgw
 XtsW6CYOWgFfkkDaJx0k5CsnTxVCuEIAnHLZTFJEV2DcKgfy3RnR9VA1lhu7UdmVKjh72qRtzBT
 bVrtAYPoBGuUnxYFoV7lwqkYrQsvhR+Yzf3zrzPJJQRUqCl9kXeSyRcSij3lxrwNJ4k76cX/mcj
 16hyn168yUObx158Lgg==
X-Proofpoint-ORIG-GUID: V3UMZO4wMwkt8h18GtLmUuIEc6Dm3bme
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXyBz/OuUqJtb9
 O8F6u4WxYo2D2mIQYC0QDWpjmcaVFVX1I0YxFvgx1dAHCt2hsmyBSbFc//u4BTzoHdb1Pccuak/
 z/ds5YPbbYfX8e5+bLtyJqG7CvMg0tE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add 'interconnect-cells' to the clock controller node. This will be
used for enabling NOC related clocks using icc-clk framework.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 0bd878629fda..0eb8b9159616 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -177,6 +177,7 @@ gcc: clock-controller@1800000 {
 				 <0>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
+			#interconnect-cells = <1>;
 		};
 
 		tcsr_mutex: hwlock@1905000 {

-- 
2.34.1

