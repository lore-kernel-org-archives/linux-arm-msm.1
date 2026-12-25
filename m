Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216151;
	b=j7vqPmq5LoIkBSS2uw/SSKTFydzrQMNkrvTm7FAJr0pZ8VkwcpnCunKme+VmR0w3dNXL
	 D0CakwgGECefbEQA6GfMdHcQx8rL/xU0oJd9UvFzAVaVJ9RvxWvRFXgIeBDCRA14FBdfC
	 NRXaAq+W/JfUgAkwlkQ5aU9Erd3GQvxUHeahv/wBBq1Buy/SehvZN20pEApJMYjsxZGvh
	 66MVsSLlOUV487+nrXz85p+wcPnYbDWpRR8267gbwZ6qDm+fKT62uUx0XcgHvorFfGRvI
	 ym7Ap0K5/JsuGj40jY+MWwN4g+kQNWEc1cYpIz8+IAQ28by07CZVlzK2PrG+mpaop8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=;
	b=K2CLfCtGvQnPc8Afmd1+x0vyoBz8MsJmmjcWzXcli6f6Nnu0JOkV4+GvWO5ZiKBnqrPw
	 nWZWnvKfpTvQ+TmSydOOcGwmJ4WdulQB/OZYDJwc2WGqzNf4sOxnca3dRiG6JMHME0bTJ
	 FVRxUYtQDM66T5TfL7mZIoAv9WMorSPgzKS8t4wQ+tFf7Tmo+OXLWnec8orn93CNFYCmH
	 U30+A/ubIH7njaqAWECnYpZ8XBzDe76sDWfMU4ijEneCiDWf0mGuxLnmWbunqnE+xDZOr
	 pMFZKeldogg2RSWGX8UGzIEFDeG5bJi0cWlIfvp1bTemyYCWCI2jEKz+Jcx8WH1nnFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P44z9MGs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnZLe4Ar;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B66606A324
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B66606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P44z9MGs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnZLe4Ar
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1XTt3904120
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:29:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=; b=P44z9MGsK7eU3kEL
	teTLc3uPTgunCOdORFo9iB5vBBzNdOuslA1tKxC15xgebgicvJqHP1xXZypVMvOp
	dWkBw/adEU9URTatQBJQD2EMRZ1Anu9sN4jn7fC8kUN+wAqVqj+sVH13i5jBr6n8
	ZhEagCJ0gj5Dw/bfZ1KJWUhpRGtEKlBl+GujM3OEXiXNX1VMRZVM7hi5e4GaKZGJ
	i7ZbUcsO+m460bLDDFBmslgYVxo4IvhPqlNfZ6kGpSABXt//drtp5qeA2+6ZOEQU
	eErlHBuzC4AMN2QqYeqALhsK0onKxw3sjqJ6ct5/Wq/cTZLdMguhH0UaFfnGpCmT
	XbIxjg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46s3xs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:29:10 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38d15a426ccso2468443eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 08:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216150; x=1798820950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=;
        b=SnZLe4ArXM8p9DYT6b9nr9A3LF8A+R9rlprm6IACiN25QMDoBQn9uyD/5gkrqlD6on
         Gy5AbilfpmQjTetXZ11Iq1ywTyXs8ursWntGmjhYXpz/Kc7+ODZAvN9YTld3JSF8LMy9
         EilmZxDsGjfaEvKKPFnz9q3qh6NxcgMCqowEVyMwlsJGkMWNF9SvmgvwE4y1t/igRWj/
         6ym8xyEbYcXudjZfX74W71ISPGCqX9mvjvsyj3FHlnpnGdf5/nfxxMiEnff4yTx1i5dd
         w2Iz/WjrYFNbbf2ciRJCwShTvBdqAzKuJwwNl6AoqM0NDlxX7n0MZgyEsojxATOfbrgz
         RXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216150; x=1798820950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=;
        b=rJP+GKT91vUVHJjlS3TC48nDjLxYnulFQ0AEmDhJdq56vruPMtvei011886LO0tYa4
         CrJXbXE3D3aD7BxWP3lz5fj78J5RM22BAWREFIts4ZXRCtfJK+0x8ku69wk9FuZoFEUb
         jEVSfBJqSv+gI2zrcRPvVPXcwO+NbC2pGaY1m/nzzl9tcMKgtn4rj8tMmyyZAGUUreym
         pkzh72TLXF4BmYx+HVAHt+ffYQNwq+CSWDiFxKTISh0ehEHFJs7h/4vmgS/cnX2ty4BW
         3ECTKfrTnx+v6lcADBkZl5yMHYz9VVQpXHhImA323q1izmhT2M/R8SShyqZmAslaclcI
         p3Eg==
X-Forwarded-Encrypted: i=1; AL+hErHMtyOVz8HP/+r4bJTBOb/lHioEZKYWtga2LoasEod7gXguVtK9u7r6T8QO3pOqTwrzttt9Kf7v+DzXzOUc@vger.kernel.org
X-Gm-Message-State: AB4q+uF8ZlnIFM0NK0o4vn6MqQXINNzmCCh/IfQbFUHCKNkXAO9bv/ea
	X6gBkq756pCdrwHMG3RLTIxZ7lOQqOmRZd8p3ivPIDNLvzgJEBFFv1sgVdF+QSQ0+N7g7n+yQLU
	6LJi+rYr+6QNAhvTHr9Hl9zQiwi5IoEAW7s75FLrB0dUdf4Q34fKDtMyaPSYWg60eAL1ZV+c0mQ
	Jo
X-Gm-Gg: AZFdTZdIRvaPuxsTI2cX8VosAq1CHsHywFdV9sKHdzty21Y1tJlxhOh29ggoXf57ik/
	n+XCz38xOYgNQ1Np1xOEUKiqidoUdHoRSGynA/kVkZXxdgfcjXoyKASiCR46v/F0lVB6SbrJfjC
	UrDPyG4vPsZcHrCH3vOV1/WDJ3SM2tTQ2YTboWaT/QzjXvv+TYAwPpv4jIW1hEn/NVJ0rjX37gE
	izcEDZTBFFZogfL9U3wb54fGJFDIol0mtcbxCj+8m0K/PzAELpvT6cVcqIKlsa6MVsIveyU0CKt
	YORWAcKNrag71kDgdRz63LjIgJxD0sHajP2v7EUcms7c0WhGYm31x1ViyMyfVCMjDkjnl9RnSXR
	ytdIgE3kU9N0xosG4TO5SE6gNOFJtUWDlWZL/Bgwe5ClJSODaaC7461B0oA1c5otV/oQ2Z3B+4f
	o7p21FKayYImDBgSE=
X-Received: by 2002:a05:7301:4b17:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38b148088bamr17940771eec.1.1798216149751;
        Fri, 25 Dec 2026 08:29:09 -0800 (PST)
X-Received: by 2002:a05:7301:4b17:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38b148088bamr17940740eec.1.1798216149313;
        Fri, 25 Dec 2026 08:29:09 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:29:09 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:46 +0530
Subject: [PATCH v2 10/11] arm64: dts: qcom: sm8750: Add Display CRM device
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-10-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX+OtNfscf85jg
 a1rVmSpv9RvC3cLD1bZh3r8y9WDFxhym7ISiLxrNYCpE7w6/ByLj9khqXnQ2lckq65FAB+Jb1A4
 3xRn8WdKIOG4/yvCUyiFu9yaV9svQZE=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e99d6 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=LIzI2DEfONJz0_dOEVsA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 2_7_j9kSXRLYXNslfMaxTVC3do7_bUmJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX2ZIlgrBCCQJJ
 kFiNie1Kbgn0VW7YddQPKgevVw48WOtlYkfTS/maGCS5dfqInhaLlBviLtb4wZjMNGPEWX3hGNY
 3hFQtv5ti4XiOPVVSsRbQB3bHAEyYRb5mJQ5FJM8HkyC5owAkpQgVdL0mjV8h3pqyEhUDIConJI
 Q61fqwyb0WqgE8lVaxBZcFgaAA7arV8pTe2GWQ/mqswxLgQPya2Pntaz19iJ/63Lp6O/dKLrMjS
 M3aZJ/4YA+4WvxOFYnyVU5SvpL2ydoOTXWOoiCCrWKMMISekiJneX8rgzwBaGs2SykYnVckHDFh
 swWitRkzE1dIulrVxiRwuF2+re8mLngsupshoZMcI8aePYXwdJc+vhcNMcYJrveZgUHE5KmcFE5
 wlIiB08M+eJJwA01F02wDPzdXe2P0qocimpmGD44vJLjtC1WrOoh01h7fPgBrPi8x9lBkHT3n8S
 vYwR1wjKzJTt+9L9Bzg==
X-Proofpoint-ORIG-GUID: 2_7_j9kSXRLYXNslfMaxTVC3do7_bUmJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250065

From: Maulik Shah <maulik.shah@oss.qualcomm.com>

CESTA Resource Manager (CRM) device provides DRVs for global and local
resource voting. Add CRM device to vote for resources needed for display
subsytem.

Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf4ec7e7932e11e4fb823b418c9abc..a8e94e222f609175a3868a347ca7d7c94e3b4890 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -4007,6 +4007,22 @@ camcc: clock-controller@ade0000 {
 			#power-domain-cells = <1>;
 		};
 
+		disp_crm: resource-manager@af21000 {
+			compatible = "qcom,sm8750-disp-crm", "qcom,crm";
+			reg = <0x0 0x0af21000 0x0 0x6000>,
+			      <0x0 0x0af27800 0x0 0x2000>,
+			      <0x0 0x0af29f00 0x0 0x100>;
+			reg-names = "drv", "crmc", "cfg";
+			interrupts = <GIC_SPI 703 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 708 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 714 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 68 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 96 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 249 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "drv-0", "drv-1", "drv-2", "drv-3", "drv-4", "drv-5";
+			power-domains = <&rpmhpd RPMHPD_MMCX>;
+		};
+
 		pdc: interrupt-controller@b220000 {
 			compatible = "qcom,sm8750-pdc", "qcom,pdc";
 			reg = <0x0 0x0b220000 0x0 0x10000>, <0x0 0x164400f0 0x0 0x64>;

-- 
2.56.1

