Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908929;
	b=r8+5uKTLP2o+BP81w7NfcV0IiK1fQctudZxz7wmwB32bTRyWRCSOBpZMvHvPnFsJXS4P
	 G9i3rmCAFCG0vev9q84pk9TyDYArFmWwctPBbWZzOnn64y+8vSt35URYlik3F+YaxslTn
	 D4EafA2hEq4bDZR/ipKNUCoNk3ivw3ciLExzCiNRGfzL6kNJeaJVsgOWKBbeC1+Kss7Ya
	 nr8qhpzQ5dAouHslRUbt4SXUepUfQc4VgkRz/mPARSHJMSOQCePCdtvGWLZBtHy088oKL
	 EIXq1Iy+CPf22POrDaSOQ+5mEX/WQa91V71EmzWP3lvi3SWLTcxG1ORF+z9JF3qSbXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908929;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=;
	b=fDU6UUiVNTB1jCXzWT3tTPRIpXqknIhyP5iwFxTa4lRmEAFCpcRNetzdrpIoAiOMbGbE
	 W+ipPIyLVhzmw+Wi0AuDNZ/Q8MB6sdr+e2gikWvCqcynTBaocyqwoegQqZ0a2WND2z5r0
	 f63+JN8BWxUmfc/JwuzisthApgaJllRu5O5B5l/6P6VihWfGRp3U1qb0iKszCqXW3IcyP
	 NqI6sXtPrecIqEi9qTnL35WrqL55Xdgc6zlozANl8TeiaXUz1nzLPFK/y7iByBSPG+FAt
	 XUWSS55iDHQ8sgbPTuDtwR1DzospdMBnotOc6CHqv1cJgkur1n87A5RGzuhtaF50mHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TXj/gejB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MMnfK/ak";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C8D606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXj/gejB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMnfK/ak
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADKCvI099152
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:22:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=; b=TXj/gejBxfcvmH3q
	hHSSAF7mVDH6cPChD1BwmkP6fl//B9NjOCgY7Lt1bnZ/UH6flaNeZnxGv7njt/V+
	BU7Xniw6PUwZaSuYXvZRnXlYKtdwK2geqJlj871CpiU1jbozfQx616hCoZrX2Arz
	5vDFvfkFt1qKGWl0g0aHbCBqagpHq529YoSgFLa3tC8FUNJxUDUW7HW6pqZrZLT6
	ayJhX4jiAhB9DCOJE5SgzMRI5EGfGX3rZNbjFwlm0RE36F5ij+g5YpGlPeFxA4vA
	xnzG2DBp6PRLG76j81na3jztI9VVt9qln+6DWqkRVKD2knmTGDbLXeX5yTfp3Yg3
	41W68g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghayc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:22:07 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e6eed6e76so50794971cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908926; x=1797513726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=;
        b=MMnfK/aky1cK/yJ48/KXXrJG0BQkJ9XhLI6DPqGq6Uufo8deaXZIgESOvurbaNLzPz
         i7pI/XwmPdTvxhJwxeMqO4f0s6Mybe9RjdXMSTr5IS5pbvwCXEh2O6d8CbRVAdKo8w/b
         k+G2krbsfl7x7Oiq5Kel8SpI4r6GpBMF1jZUkjYLQ3O1i6fpOCLRWIsQacNEdIOw9gub
         0qrKseIIBMAcZWNbeEMRVEw3BXN/pLUlxxx2mz4SgM8QlFoMPWKGKGb3eVNjUTIrr1CL
         982ZUcJJO659VkSgRpvtDPHgWZ/+9WdhK+xyuH2b6lGTX5ly02xIbPygy6ZVrYkirXG/
         FBOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908926; x=1797513726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=;
        b=wLNf+x+bBgehiRek2pVfcnBeW2ooiymSbPWo7q5Vl/AyG8AgFw42th1I7QpI3uUMTz
         AEv8Ise3TDtyyTHK3aYNk8j8N/Q6Wb2tk3RDLlLpllKiTdU+SDuzaLYmIZs+gK/4Vp68
         +sN6uk7zYd8rffuJ7yKMyFuPt6GXXqMhH+5sU8LazBdaqJmcCShZJVvILDlvZjN5IKI6
         Tc6qsZeLNnlmo1/6oI6LI9huoqghbxBzFGVtiWsu9wTtz/PpXeXVIXvu2r+DVNc+YZcm
         Px2CTwDEPxOC/1fwRu5bJ7dkylQ3iP9VNYeyJuJze2k0PgFPG1ckp2uK42KZYu5Tu8PC
         7hNg==
X-Gm-Message-State: APuU4Z8EYOrt88L/sqDQzgiJh4ac9MFTxyEc0IEYEXQez4LYnpcB9yl6
	qNXq/0KuRslXYGNJOLmslGfEU0LgjtOvTkhmVSObcrA7LhkmV5ukmCleS6npbXT/59svgJcYimY
	NiySHBPct5s3OeRpejT/SGQtcFQXaxoYw4kSajI2lywcasLcaAwLixlBJBl9BcdG1TBtD
X-Gm-Gg: AZFdTZcjL9dmg5IdTzuWOgnMJZeQqF49S472lFCm7NPXO9XhXOwcA/i3QOp7htJuTZK
	rHC2rgYeWSoIQFcPySPRXIShbBxyByP3voBYMpVJAbNPHJo9Q45MsXKR+amVwK2KXggm7MoIUOn
	xgD9HxXEabykFbKSCue5sJeF5G/ew5ytUm8rcFfFgBANmqVw5kpEIS3NBmyDRiGkxtbdPOZcR9F
	DmqJnZF1YnE7BQorlFEWxZzMt0O6NdtrykJ8KeiicG5kit5NLoq/I95JyYr8PY82FxET5HOTrP5
	FU6ednzYn0a7PedZ9JZemh1jje6KzVQXVl/Pi+aq4ndg/hV2wvVoV89txcz6hJJBskQ3J10MIaR
	YCEixtE15t4MZ9X4gQUahfGcuTkD+JvxKdvK5pKp1aS9XIYiRbHa7tjlQE361X54A1uiohHIXQw
	wHyELWo0FyUQAucsn+vaOMfTgEhQoffTGzBedMMWefz2IpyS9Lzdv9IiCL2SX0Bw==
X-Received: by 2002:a05:622a:1794:b0:533:340e:7483 with SMTP id d75a77b69052e-55e7d8fccdemr93022881cf.5.1796908926384;
        Thu, 10 Dec 2026 05:22:06 -0800 (PST)
X-Received: by 2002:a05:622a:1794:b0:533:340e:7483 with SMTP id d75a77b69052e-55e7d8fccdemr93022411cf.5.1796908925930;
        Thu, 10 Dec 2026 05:22:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b045865132sm12370581fa.27.2026.12.10.05.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:21:57 +0200
Subject: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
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
Message-Id: <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1702;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=keZlkyyD+oUVmoeNXe+ZQxJHVwnpYkuVqcX4Va0Ct5o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqd4l1y8m7lXeo0sznY2SXhEO4j+vFoH7cR8D
 IvXjNctypCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqneAAKCRCLPIo+Aiko
 1WzdB/4iJnIdGcU2DYqg/Z0asrJewQxC2YTgkh7Zg5qnhBw2UhSvGu8lYQUIj/cXewVble5Q7eD
 cZb/m5uUgr8XngIXI0jgHUAAu+GLyTzS75L94hzqMtbtaKCAxY+fYl0B+/9h22TBZWsOyLvVehW
 aEkg7fJFM8TQp6miWajWQhzwfEoSgKxePcVbWvFUr0NcxHCyGQxJm9ky/Ehl9YOGV/Lsdq6CikT
 1UivSDyyFBr+5VsPwRl9FwVRsHZ/iFB2itYej4fZdjUdTPNMdLihKBBqDxN0clrrxnSLq2eevmD
 dulIlWXJmYo1G709RvWZ1gsIjre8//hFBMEI3h15AZKXgU24
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: yJgrFbvMGiXG3ij5WplhDMgpHtxJVLPq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX9fTeamXqMT0U
 K2DuY2FMUPrFSAz7T3vu25YzjZF4genoGAqYeirvdQQ+g7SDFaTSLVSFDEoAUsly8cNJzHRwJsg
 VIUMysMNX9McmPk5EbeZ+KBTQGs12lwkfFXFPVr9d7J9bd2A1EsVvBlHob9SdMw+6Kqo/T09eTN
 gNUdCBn2J7MYHmAilNyBf0zlQpl4/xM10pAAZ8T3BvcFfQ9+IqzZZMOU7FOHMqS++PrDwq5QLFs
 pufefy7xlIIGhohjepdjd4rgZ98+M7qNvJ/zyovHNjzHSc20KU54BSz7ViXQ6j9E1ztsboLoQNS
 1oHoPdljYGMywJ/JI58CV4Kn1T57FXxHNG5Qt24DWE/FCwKTkuD+yGONV+kgxrPDNmrPtbUmnck
 8B/+P8Co9g3QL8452O8wpAbXK3WDCiVVdW/PHq/XAqq1d2f1rHFg0IjXjvb3nUWGbsW/1mFseoV
 Nqq6VX9xZ1OSaeNw/Ug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfX1oOJuWvz7iM8
 5mAf1t5i+Vqgq619L2qM9C/528ezHrCyPACRYFqxP/JZtnD83mviNxk9qeCOdBsQBkVn5kkqfT8
 opb3lWBTD0retTR2/grg6KO/mBK/MDw=
X-Proofpoint-GUID: yJgrFbvMGiXG3ij5WplhDMgpHtxJVLPq
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1aa77f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=kCfvZJGldO2mi53t-5YA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100053

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

This depends on the fastrpc driver placing SDM845 SLPI session buffers
in their session ID window.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("misc: fastrpc: Place SDM845 SLPI session buffers in
their SID window"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index 97897dd1ecf8..f08ec998da3f 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -3525,9 +3525,22 @@ fastrpc {
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3

