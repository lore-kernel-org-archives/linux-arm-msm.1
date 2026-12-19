Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655145;
	b=BEqSkBUUoWtOsgHIM5l5gw7Vw38tqfVviu19xAy2cMsQMTz/tgqfr+YXlYAK0uAiN39a
	 SNHTmXk7rUFLOlWUg4GQEHzvZSxkJ7tEdmbRy4hsSjIzX7XdREPra858qsbynmLjizH1Z
	 EV7orGdrwm8Xv+M1hLiR6TEP4+y2BEWmYdg3wlN+5htdYB/oWcjOLUP6r4kW9uldVzXZZ
	 dHm5SZsFoUQKUZESdnKydAGRUfrNcYGx+n/m5NxwMBX7NUzddC84yBn3t6pAPxsVLvzac
	 lJtTc5QANNXqt979+ngFqipgQaDCBTD9Q+OxKb3STyNLJQl6O0Q8FD++wnePpiQCDMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y/cJY3r9L714e77MJvrjAcqGi0PGrhtMfK0pwKaS2H8=;
	b=F8/7Lak04vn5kkCoLB1B52d/8d5sKKiUntSVn0HSViWbakFY6UsqsVADUnDKF0cY+PTd
	 mBq3HFQ9iAhnfs0FvfsJd2TFNowmeJ+semTGkM+SaljXLmAXzHdIxbwmc2NpnFPdpsdJm
	 WjzqdxYDOvMG+rhJgBw19ozYIYwVpR91XZgaT+cDFAJd8T7HMMQtIYSS6Sz8lm5+T6z+4
	 DK2zlUtoMV9qsrN5FXdiUPzb5UUhuwhIwWYr5wHRkf1YFnaaGhMCsmkVmo4YX+Wr/micr
	 3k2PJESRn8xrWm7zykqnnFDLHihCmoaKt/IaI2GJ+KsRb1zuH0xvDzIBtUi9oeg+rsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jlsc7b2Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AlrXsYlm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E40606A32D
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E40606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jlsc7b2Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AlrXsYlm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2ksKX290435
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y/cJY3r9L714e77MJvrjAcqGi0PGrhtMfK0pwKaS2H8=; b=jlsc7b2Q1jrt2arG
	CcxA/N/cmfsSO9mmueU7NAMLdHav19gEqLXlOGCKM25qNv/zcwSjJZDGNmu37Q5E
	z2ck5oiym4VV6Nj5c6E2mbAwvK14P6BM3kZtfBAhMIsZkqsJor79mhoLFOmZsLnh
	m3rZAzU3A/xqAT4Qu+zG8F5B/asowYNsKF37n+41BB81ClrRHZTG/frWWN5H1pXs
	oJ3qFHbxrMILpGPolm6mbRGtAGMEwLlReUIatJIgKJrrUgfSz6j1OaBYTDUTAqze
	s5+0GiLg94UdZnS/goZESVRE7mnioklVtqXB7bSMOkE5+ySaquaje58RWzcAjDIA
	kguVJQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g9mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so7596568eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655143; x=1798259943; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y/cJY3r9L714e77MJvrjAcqGi0PGrhtMfK0pwKaS2H8=;
        b=AlrXsYlmFlYHkRj88giE4lM49LWyHWkd7+AHrg4/RCXxBn8aGdp+2czWGCjNB/HDP3
         /qWcohl/+cNONhdHqDGLTTtTBzZSZt4qCSiBX2I5wmBOuoEOyIepLXtYZ7nKSsWfaaNb
         vRZ0a6pC91DxBl/+dQfd6DmohaazSN+vc2+C7UJaS4ILKb0nA0BTDxfpAhTp7lwN5Py1
         UkoCEMn0QNsgGGdyrvLsFXfag23ubzmJ1OA0YReFIpw1bELZzj8rELq2FuMRu0z9uJvq
         +LofBBkb2PSRdGQ1nPxDEUkj49LBiE2Klw+0f0yiu4zFTS/HzYaHRtQAU01saGwazbk3
         M0VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655143; x=1798259943;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/cJY3r9L714e77MJvrjAcqGi0PGrhtMfK0pwKaS2H8=;
        b=ds7GOdfEu1aKhKVqR89ElNGSYdX2YbvbZ1Z95emknXUnE443UsfdpgFGAWjBAW8u9Z
         rBQ9TZb/1y9eurUfTYCpvDBxb2OSvDQm0l4HfWQOerDem/32tm+Tdf2Dr2QR9Q2Z1r72
         CouTtvr1ox1viA3/2BKKw2fjvYTCJ2sORDdJ40buG4QNYV1VUGjJC5Q7hO6pEIjXFrxZ
         bocp2RBmamV/dmM4a9ikCwjnM/c08C5pG6VhQhHrpvK/Dqh7uEAujLcKkMvSez0twLWF
         tLuezC+J6ZsZxhQ3t7YYKjZDAUgplYjfWr8pxb4CxT7rC6wCNERyZY+Rf1Ppz9Q5SQ4E
         xFIg==
X-Gm-Message-State: AB4q+uEhbwDJM2CxIDkkM+GNn7H/oCc5iz32SVjv8iwb98cx9Tadx2AJ
	7G3mnW5EkMD5mpOc+EY29wnYfjF+UhMwMdKc17x6p4uL8LEQ+qGKOVur68L1xmzJk9hStWc6HWe
	tml3sSIksBrROD3VvG53dVUDDd3Nmz8JHmjnp6FIpG4LwneCSux/B8k15AgRNQwpoDukb
X-Gm-Gg: AZFdTZdrEN9G3TkGDRnS32vIUovY1yGlonVW0Km0mUentIVb9RcyBhRGs4gXAJkb9YU
	f/7wuHm8AkfqWklj8sLTMadgn1OM0SsHSucFGrioDlArv3U+erfQk+zGfBnA86gA5b9wRe4w20o
	OmRkXsvU1PIBEHB9ZeH63lzLlOfVtchj1L1KFADzXm4nJ74yBqNYsC09vlkZ8djTErz72FYrlqE
	zAAJGePAI554vB/65Xrm3zlg3MjZQmr5sY7dcdz+uo/thNDl5OWNRWev6u5n/2UUlaxHuUcZmGq
	LB8a4FQDlM46SvUNm4cw2nilLAf27OqkTG1J5Igzjm3qIDOd8c58KJjHzQqh7CcKGnTwmCDWHh4
	QvQQbqwCqPF92GX0WNx/xfOyYGv4SlXMneR+VclQPKXkXFgKcPARd6Iveze9N9ZRIcinXrctcfn
	r/49gnMSxDEUbo4U0LaIpdq/koTLdoRTJqfNz7GrU8jffSZTIg+aEoq1m1URnQ9UZpeElBMQdVD
	dc+Lw0wR3n8k8Gv
X-Received: by 2002:a05:693c:2341:20b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38a9f3c510emr198550eec.16.1797655143452;
        Fri, 18 Dec 2026 20:39:03 -0800 (PST)
X-Received: by 2002:a05:693c:2341:20b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38a9f3c510emr198511eec.16.1797655142874;
        Fri, 18 Dec 2026 20:39:02 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:02 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:18 +0530
Subject: [PATCH v10 08/12] arm64: dts: qcom: ipq5210: Enable download mode
 support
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
Message-Id: <20261219-08-dts-v10-8-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX4/WfwhIBC96E
 StmYvjk2SDyngb86vXCD8dLUSceSfrB95c3vJiw9d9UCHUuheZweitFpNs8a9zwGndPtA8YRmdu
 XbTrszF1HrtqSmy8+il0LQIk2ekd2wZfAJMb3e4bKXcua3lQS8rEFsj32K37eRP1zTKGLxfztat
 XwJQ61n4Qer/B1yb7YZmH2+24/7A1yCyQ30nJqSGKVQg2EZo4IJLRFa5bE0bCyN6j9wfIXECLQU
 XmXVw12jkTV8zxYx+CBbDi94H8c6FbjOUac+rGt3A4GuTfUSHp3AxILsFMy3QiejTJUzPzAHGad
 uO1Licqjkk1umx9ztv97ioocuPlIFHDS7TutQ1gNXhGHL1V6j3Xnhp+txbI51slPzIqRkXO6gXQ
 CS8FkYTsKWM10KC/yLHgmSxFmIkqwtluAWYQCNv77sVVcHbvOj+zfR0JU76Q63jvPTL6eBW6ENl
 NzDDt9mpgNb2tfYg8oA==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b260a68 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Z1SsOzVGKYioKmY9djYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: OvJXZA3pQaVRQr4C7aMZpuKuhc-Did1N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX56hHRYw14OIo
 53pjzen+eBVi8LYZu0HhM8kw1T2P3rjdqWHTeIbSaqsQugyCovqWSnSrit0TEkUeXlSmFkpTQsC
 StH9ZIFMh2gZa4NtRQPO+Wqrn5YvRxg=
X-Proofpoint-ORIG-GUID: OvJXZA3pQaVRQr4C7aMZpuKuhc-Did1N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Enable the support for download mode to collect the crashdumps if
system crashes, to debug crashes extensively.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 1110362baedc..2be33ffc93d9 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -121,6 +121,7 @@ optee {
 
 		scm {
 			compatible = "qcom,scm-ipq5210", "qcom,scm";
+			qcom,dload-mode = <&tcsr 0x25100>;
 		};
 	};
 
@@ -417,6 +418,11 @@ tcsr_mutex: hwlock@1905000 {
 			#hwlock-cells = <1>;
 		};
 
+		tcsr: syscon@1937000 {
+			compatible = "qcom,tcsr-ipq5210", "syscon";
+			reg = <0x0 0x01937000 0x0 0x2b000>;
+		};
+
 		qupv3: geniqup@1ac0000 {
 			compatible = "qcom,geni-se-qup";
 			reg = <0x0 0x01ac0000 0x0 0x2000>;

-- 
2.34.1

