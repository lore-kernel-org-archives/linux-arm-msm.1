Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591128;
	b=MxTwAxt9Y7NY6qEd+lhayTmABMj2VdqP64GIm6j4hZIz8FTeyJwIshO7BdkNBQCWTCwX
	 gxDkSwHGnVcRzGywXovUslTlGj+0WwIaEfAuVyJCJdyExBCg13PYvKTLrbKBuBQR1846i
	 9eK08LX/fArq7m7FP+xd6RopKQhD0wLaBi7kcLATUI3vKUH/BsGYJGuTYSlu9ojov47Wj
	 IhF/zg9fQc4C4e4NagjbcFzZjrCkAayUqf6YRdysNQykAoIDs05nSI6eWoIVFnwh6KOKL
	 pQOAIEWbrL8FB1TYk23eJu2tTx4e6RpsYXMYFX4NKnGKOjYZYunCeF+nEvjL2W2GvUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=;
	b=vdl/wNCV5ukn/hLs5m2e3tbPuh9Fme7NNCgWVR2d0C2n+rQZjHuC0TE2gDGj+Unr5B31
	 rFgmjZPmQ/zE7niE8oCuEVEktkW6PmbRNmU4IjyesilIklS+ONT+qDqGMC+G9KfqGqWUM
	 PrgdKpvxegeTajiOIJp//qu3SlSp+DFjsitv+JcFEtTUcdB5e5HRLF7bMZ7IvwSxvn5U3
	 f5OOLq/ciJBL6eG06CNR2gSjJ7yrA5jupUhfVQ5Y85aoIUoS2xKl4uE5KKkIK2Tgenw9q
	 lo5SrTOo/5Qzmi8QxVAVcSB5jrQvTm6v1ih1juehdzF/qmK1oEDpwSWDoW9SAUKTn6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NN7rt87G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AF2VwTBG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC945606A690
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC945606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NN7rt87G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AF2VwTBG
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4mGX3006410
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=; b=NN7rt87GLy1l0P8v
	6jpb5uC9HzQZVLVQh2RUppNoY9UBcXNlMpgv2ZLVGi33oGo5qLc0+ls7GDsbWD/c
	ZHfNolugi4O7HRMzwW4p1xg2fRwBbE+Gn7BjIRDsYEnq9txyIT5aef+qSLcsLFzo
	CbYwWV2ZWpe2P6IXzW/7UjtHJ+KDU1wrR3N+UXhrx8mnI4nGUlhcfbW8OAQYr2mD
	T3n7LES9qoR+Wo03xTGmMqnkncVW8TDpUtw59bAfQQYqgUlHDwpLz6jFtEyscvT6
	UrKgrr40/4TFjuBBp+Me0RFI+r/hASXGjnZXZ04wrXNNDNGW/edwKQTHCLvhxd7r
	0N0Iig==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg5ph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e4825e0729so2170708b3a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591125; x=1798195925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=;
        b=AF2VwTBGQz6E20uSWVtW3tLsg/6gCPGdDvUkbNBd76MZH3qHi8FVB/bb2jz2iQsTPa
         gLweBv7zRFZ3Mzhn3edTl5cFsmbO0AHLTxLFcg2W/AhdrYkHirT5UNczNu9F7kkybHa/
         LSFtz4w5SQ7h3+f4Oz9+nO6G9wupaATlRcetLO9E3OlIxx86J6iZf3rT2GC9lNtk8GoX
         4NM4qm9bIH7klhhIrGng4S2Y7tJzhsi7NcbdsS7ygPvuloc8umTB8fcEN3tTQ5HG6qRh
         QuPLfnGsu+JVyiXFIk/iI5iPYUQJsJw8FSJr0/K3ZeIo18VKTsQC2pZ9U5ZDdCS2h+XN
         xOOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591125; x=1798195925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OWF6FxEgbqlZ42vrab2rb8iXq+Ig8s9/2jJ8Fk+ooA=;
        b=J5PcShG5iqDR7TrMn+23y4KDZUW40xz7zwvpEma8UAZtaFxxwFiWDBwjPRCYIrpthm
         AlME5FWwuhHRIN5pc5xnvyOO7Z61eldRTAUt4cRugOvhEXVbJ2HvRGpnvkaa4PDyou2Q
         grMU/dbiJG0O1pAAFfO2zYoE00gzhuZ17dXWPz5FsVh86xx6VRJvUb59gOBMBKYM8ft5
         3OgTYoUngobdaYm34OxG7z/7bc5h/CDEur4jeeEOupS6xQxOALWKTCNl4tCm2Sd+uefj
         pl1MMvQ/msxAiKPP1WrixETrRjWnb3rwKXV/8dV6L99+TyET+kC3ca+p2mD0ZlYAPDVQ
         rsfg==
X-Forwarded-Encrypted: i=1; AL+hErHOU6DkxoQDhC6wpDDnRYcbpugK82lAsblD1k+uw5TCFfamfV5dyP5rQBtkMcvUZDCUOIhLsSQ+MsbSBPn2@vger.kernel.org
X-Gm-Message-State: AB4q+uG0+vkxqzvcUEV6akNiDz/+CKzLZYQnn8C+iRnSB30XmEBdK3FX
	GfizyLICR0IYBI9AT45I6Rsj5MR91RBeTdmXuDZogAc99vnOLvpgfSuOHPH8gE0+aRzD+2WNTUt
	rC3zw9o1ontdkV25dFTiyjAQ8hZTYIPH5xkCyJsPTXCdLSWwMeK1IxrW6v1VMQc1xBo2C
X-Gm-Gg: AZFdTZcgBZOniKZPMizwZ1i9P6d7btHPAN9GXoNviRIfn+N8+IA/voP9OoeAycdSobm
	oCo+d30fmxwsHf5Xan7O6cnkfpOPvf/FOtr6Xn9bIhLf94tXl67j1BBFdKA8PLNOFoquTPvnwhD
	vLzNwZH9UntO/a7U8jnwiRUwT+L6Hc/RxFk88+UopXFjEPSIGCIghxh5hCOrAI2k/oL6QwF6ZUT
	PuIrm5Ru9OCX/8azWzAx30Y+rx6/10EyYKBqrDEndnpBLUXisVVn9Hv1NiUFYueb3b/j+0RXW71
	OeA0yYn7juNoW8/j+KuK8B8rWTPDWzaEFcXztMgnAaQjGHw7grra8nVbXzy/DpSoIZHZIrJOlSY
	9py+SMlPIom6XkJRKWUm8giIx3gT9vVr3hNvVxupALOY5PMwj18pUXTmpnOYX7Zq0zspnqClpDo
	5j1LSHR1KP7e1BTkA=
X-Received: by 2002:a05:6a00:804:b0:88c:e59e:e168 with SMTP id d2e1a72fcca58-8f22c5e0a42mr1566091b3a.52.1797591125388;
        Fri, 18 Dec 2026 02:52:05 -0800 (PST)
X-Received: by 2002:a05:6a00:804:b0:88c:e59e:e168 with SMTP id d2e1a72fcca58-8f22c5e0a42mr1566070b3a.52.1797591124849;
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:18 +0530
Subject: [PATCH 6/8] arm64: dts: qcom: sm8550: Add MMNoC interconnects to
 camcc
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-6-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-GUID: 4oKqo2SfbGv34vAs07mIkMKV7tnTHA4w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXx5ppfD70xNyU
 SmHyvZp3kOI8vxJMbdAJTC2A/emH1AQeNOtNurs3jZsyIXw/9xVA2mbAVk1n46zmk2tJvqJv614
 ilroY2SwDD5Wp+LZh9My9wZCO1uKFH+lpJwQJZNdhn/AfkL027/vzkmDaBh57OPxvfK5ZpkbAxW
 IQ+W98Cu8p0AVLFeYr7CRolqEgtoxc5mxK5LXlNlO2z671Y/9drTS5RmmOtiAUUvfQrOgYTFJ1j
 DNrgOhKH1mSKWdVaHzlc9hSfq11cdOVgnHhtqFIF9Ek5fmgyghUPYKQk1KFuk/aIRCKUHflPKIT
 i27fxxU/O8LW9xPim8tbYnvINS+Mtm3vHlkrB1o8qzcKygA4SEyKEGVfM/JBYeTxOyQpHsplWqs
 nTDeL7qm69q6is5e/MphfxzKlsoyEZRllLL+6yX7mJd5bEmPVGkpLOdYWK7pjsARCfZolIma+El
 MqXdSN3/MiejogWSwvw==
X-Proofpoint-ORIG-GUID: 4oKqo2SfbGv34vAs07mIkMKV7tnTHA4w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX73UUs5j6ce7Y
 jSJWf1f0nWQgu65jNMrKp9sgUcXRRXUVSAiw4zy1Y/aAJDryHSYQFHTs6zUOvaIt9ui5gpEiWsu
 ZOGN/+vax29um3mhUzktTwpUhNO4raA=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b251056 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

Add MMNoC interconnects to the camcc node to vote for MMNoC bandwidth
while the camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 9f842ed5ea2cedea207bf8a70dfc62b78be80611..9a064843df3d3b8650905205ed3012bdaff656c9 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -4092,6 +4092,8 @@ camcc: clock-controller@ade0000 {
 					<&rpmhpd RPMHPD_MXC>;
 			required-opps = <&rpmhpd_opp_low_svs>,
 					<&rpmhpd_opp_low_svs>;
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

