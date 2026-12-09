Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799854;
	b=l5eaGClQlsISkutLPoW1t7cG3zRWDwTmq5SJOiyGnz6DvroTdo9WKbzDu1vvSnmfaSz2
	 2dozTSJ9ONUneLGxSBt7tqUZwhmvgXNa7Urer6eshbGqnkoMi3yOJViOUIp6ZAe5SiCHY
	 ZA0PJhezLrQdwMN+XJuCHI8AZAPvlDI/xIXd00nJi/tW+vLOsZGuaZFyDIXFpWtZDho7G
	 nHZjWDrb8HL35vCONtFk99LBqacd+yOQqye52yutoCYGpZ00oAh93+Y4n+8yQOx24Ex6o
	 NdTteFYMWRQNshDf8fX7io8yxpLNPNJuvbSJISLd2LsaLuHwDrDLZALk8lg0kfs3RVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
	b=Bc1H6NFLZEjSX/dIcuXTiWyMc/CGIJLfeKLDaqK839cwjwtranbAXemz04bV+nj9T0wo
	 xOcqL1CQHkSWlQuHxgSRsQ4DHtBSiv3Gd3jKVgRkLW4aZEmqNbULKXebeKaTdQ0hlg3KC
	 oeQLW9q3/9WxEE8+cllvqgwt3tiTIyZD0njYGYsjOla8HLxIYvt4ie0OtOYI/iE3zWUxl
	 iFnE3J9u7qHfaPQsaSASKWcJGpIEbSCCkUzr5Ft/cOPbT98TQSaf5Qjkzzf5PmvThOyKc
	 0zrtWV38ar1a/tUyxXX6EXJBcUB4G2tbPsKAAsRSFuxLMupd8MIUMfqdQK12jBZiebQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVXc0fG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KJovHQpM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE79606A334
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE79606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVXc0fG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KJovHQpM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94StnC3769728
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 07:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=; b=koVXc0fGGwk4OokK
	MAcnD5oOT6OHzWs1kj0jWmrQbHDgkiFqnyCjcckdfNw33lIdzOB+CiVDXHQGs9wy
	g2SDqXyKsFa1F+yf/b8X+l/qiTwt0FZpjVZ4wcCsqb6nz6VRwgyyMjXikOA6OXyG
	dhbm5/tV0GuzwELyXVDazyO0nMotcNzS8M481uXMua7FQ2sCS0Z7GRjAe26UlhQK
	Rw/1EOmX0+CxLlnFslpXMyt4aGaRKMV34KweomDNeMpwSBcmSjbs2louywT1Vzh0
	A5Ghyyi70VkAZ8w/4MW9C2MClyaVmrHgllkOj2LcbpgxG8AIm5+wBHINm/diB+J+
	FcrKHw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresa4fx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:04:13 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso542697c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799852; x=1797404652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=KJovHQpMDBdDjckIZahb+afvKGI7PgUcsJVLhsrToWKAIMNzGt9nkrgkFmWSqzetyP
         XJlJx9+RHWiuYRr7ZWjrVtfUNjHbAoBuqOYNO4nd7Ej2BXvtf8Eiojdsk1aQa5dj5VLN
         yfUugxsYbxm0bH4KGeHjSEnvtxjTOadY3a/DIdkxDHznVUkOHD0rNTrVe+8Ky2PXujXQ
         /4yeewpAwpXh218eesZn+qv7qCf5VLVGSxXP6uPXv6M55gaSfbYamjkihgTiAiTyq9ve
         KNy5X14sl1wo3xkNvXCGAysELtKJfEGa3n/v7oOLGWxxYyu6JPplCKghDwInkzABQwwR
         R2oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799852; x=1797404652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2k5f5npwtRLIaghvOUOmjD3I1TCwuUuxAZpwcCs+caU=;
        b=vIzgBcTmojtOvgPSbddOFHD9dkEH7HohcQWD9fVPS4jG8mD7J6l7QUHoD6U9WP5x+V
         Ar7CaiNRXn3vV0nQw+ujSdjarmS6e0DiCG6DoZJkrRBZs2t+n4Ae1aFgodOq5rCBgOc4
         Ik9xE3Ia6kN1THdPNbnV8Hvlb0pYGlp/sf9scw43RKpDW0IHxzDPYV+cGXb7w/VYL2BA
         I99u6ttgH99diKx7qAdeY+Y93WUcGNsMqe++S0IAtDaSSAQOJ2lykU8S7uoXBrnvTrmr
         Gr35qtvGQMnhrlLwLsibwPF4IshBiCDzPiM4UhxpzNKCOMzihnW/IvBfqSxYCkVeoqHg
         yNBw==
X-Forwarded-Encrypted: i=1; AL+hErEyBfgXTKh1G7dkjZt9NEcH5yGZ/NR+nZ2UD38iRhb4AgAcHK0SEvt5dheZIeHXhXRK9L6NivLzGgB/Nmsl@vger.kernel.org
X-Gm-Message-State: APuU4Z+nEonWijCIYYIoozXZHeL6+jKj5Pw2o636FoJpRvBvvBcrGu3y
	AqBtMcbgBd6XGC9IB3gWVcsAn0ZiJh6kcCqohMJc1SclWog2O69JSCUr0uAPVIfQyKlpi7Fes7+
	eS1S2OZ3TN+RG43U8kPPOKhJedFWlwzGhobyx5jW/O06prLyvuSza2ZnT7xQ8Lw3518er
X-Gm-Gg: AZFdTZfSYLiD+FfaII4kPYsnaUGtXu3YstBSBWKemkZznXZ47nWQtSjJNVhFz0LmIgr
	9i4ln0mSrmPIvxm/GYSAz54MhmiZi/I1bScdrIHthCKWjXsa13obPc2xN9LGTwVa6T43jccQbq7
	ewwSCis01Ij0UGNoSAghyZJOpixyo/UHndpIv1oPS13fmKpS2mAJHFIxEaOCbqtLCJKmb0mWV0t
	EFIsBKdRl0s3Vw2vHEk91sBf1cwgSyo1E4D82EKCCchMwqrCKJaOYEKcOCIE0ve+HAAlwu2jUrs
	YTb6nrNb9q+i5YME/xBBzViPt+iCa/HkX7aztruFi/1MnyDtN4K347Wj71rEJ3tnA3HmAWSkuH4
	HunQMYIedPA8j6wIwa9gWtiIUZA0FA8GwlBJilE69YfMqIIhmqzBwUEmFDv68DjQ0jK/h5FSKwi
	zX2VwCZLlbgw==
X-Received: by 2002:a05:7023:a5b:20b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5fe84a71fmr1376608c88.21.1796799852309;
        Tue, 08 Dec 2026 23:04:12 -0800 (PST)
X-Received: by 2002:a05:7023:a5b:20b0:1b4:caae:3324 with SMTP id a92af1059eb24-1b5fe84a71fmr1376583c88.21.1796799851812;
        Tue, 08 Dec 2026 23:04:11 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:11 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:33:44 +0530
Subject: [PATCH v3 2/3] arm64: dts: qcom: hamoa: Add opp-level for UFS gear
 speed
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
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-2-8811e1b91326@oss.qualcomm.com>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXy8HoCR6wq+k0
 xcPgxz8eLtbkcqILwZnSpn1gsbISqgIuS2O1CtKld1UWz1grbTUHKxKpe4oZBU3aRvBeiIoGpy6
 hjZIc4bgX8r26RvFG1W1jrCqCA0v7Yc=
X-Proofpoint-ORIG-GUID: BSSJbU1OpyJwkz5IB6TeXINM3e0LnoLO
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18fd6d cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfXzyK54Y2QHmjB
 8H34ZV15675y41s4xE6aNqLFKV5gnRHEz+JPktKa1kPYftYJ/Zti8xb4+LgiqqOh5u2Rw9Yf4U9
 ySW6Rsu6m/lE9JiOV4LfyUg7k4MV9nMWOYcAsH3UsHWIphVQtrbuDvVTmmanpW8T1nTNRJDUtIL
 xicd35Qcx0a6uDTaM28bf0uaP9xrYf4yGc/HseGxKx185JU6dnSNV3NZoHYYhS9/+AB2Ari+O1/
 48vmBDdwNmgi3AVIRfnnw70KGCqfNA+2Lz3zuvPIZDr3rJ7aCE80v6xbugYwXiGqBtG+VI9x+Gb
 5u8OIjtVs7+GUz8krRZl2uVsAzTWq2qKlTUAmEad3OBJwhyWOuLOTsK/ubTkVAyE9lCPxjBJnUR
 nbDVXplpgFRtcWdPOLU4OZZfQSu1cSpzgNWBfkzLJx8fVN1jN67nz0t5gFY7tUXWezvkBe/cUEe
 Rc1PJibUX8mwZ5/0SGg==
X-Proofpoint-GUID: BSSJbU1OpyJwkz5IB6TeXINM3e0LnoLO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 75MHz, G3 at 150MHz, G5 at 300MHz).

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..71c8a428de51 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -3946,6 +3946,7 @@ opp-75000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <1>; /* HS-G1 */
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -3958,6 +3959,7 @@ opp-150000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <3>; /* HS-G3 */
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -3970,6 +3972,7 @@ opp-300000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>;
+					opp-level = <5>; /* HS-G5 */
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

