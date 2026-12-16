Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423993;
	b=q1sUIizZSJq1j635ZS+0WvvLLtV+0JzAuDu1CHHmdyp7mIWjT1trN3BGf7sL2NZ9TzMf
	 DEi3WyrvVys3CO6Zwf9UQiOjNgCPWbivoKk6Zw6bqqBSciC0ftQaiv8dmB58g8jM4VGZq
	 ngaCKPU+3rmLOiY208/mNuacYfwVBy4XhzE/3evlCTwkQfWAVF/3g4Om30H0O7xEWxEy4
	 eTV2XIRYnbabXPqTewcr3n/OnnQu0DfecsJb9YvLUNDJ8B4/ejWaDs0DBgCCvzQTEZCyV
	 Mc7Z7c35pG1tpQEY/gDVzIOO7EYKDb/XBT8PzQP7VRG/Hua2rD4MyZ7BUwVLMeP+kWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
	b=EHCRcCI8frcrdYfTrtUQvg6kZ4O3yuFqYFDOi3aXW/9BFGsBLgehyWfafUmb8jCeQAZ7
	 nJdjmlhp+Vm7Xvpj+TZtoDfniT8RCMf86+DuvbG76ZFvm4OAAX6JHdot4LSzAqkwwjiZd
	 5U+K3/RznGn/wPMqIunhRlSF/ahMbNX0k13nlS0Hd07KLC6cEFkISYcF4wAzLtmrRIo3b
	 xDFiBlqgbVpYSqxOREMkfMZVHv9UY3qXcrJ7TKgaUagmyR8ZeKR3r2R9jeFsjwY0R43f6
	 1fsB9+k7KSzPn8p0LerrBZhDFIibeUS+sakBN617iNT45RGjAKaubKhSbSN53f9tG2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HubM43qz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fa3pcrgB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C034F606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C034F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HubM43qz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fa3pcrgB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5Gq3380507
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=; b=HubM43qz/gSj4a25
	NCdvjXyYfhYFdHFhNMcutRLXLoxXlnx+GmU3wpMnzLCTdKxh2zPk6tqJvzx12Gwb
	fX+LuK6+kkLf9GAnypI7bqcs5SjhhkK6ymR36zQlUlCtXNiAWcXPZKL9wb2TfDXY
	vpS+/qjWBlInE0sxHhKmjFGkuSw4eK148yf8qn9YgMaeWEN9N+m31bmWlcybL2+f
	wmoP9kdSuXYenZN4oTXy4p4qN2uLFJPBISyPuqbnRY76YR4Wzp+NhRxaeb+YLy1S
	L5u3O6OG9+xzM/46ik9NOIBIA6OJApRl4oOtsjdA3P+u38ajEOlkc+IQGNoO8RtD
	DtRSmA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a92bv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:32 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so2016823a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423991; x=1798028791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
        b=fa3pcrgBOKQ5BcwPo5LlxcIUYJ3Bt63qWXmCXNZXdmdsu3uLXTKsf8p+kQ4kDEbqyw
         BNix2zgG1oCYwWa60oJb9tLhgvxSy9+4F1LyUwcPfVmqDWRVsOu5AAxbJ66brAnmvhVi
         fQNjZs47wbdp5Fgfz29w6TgOHhSoLfEf0rGJZKICFmkAmXBsiva6pBaIIPdXRWg85PmQ
         ruf7lnG1Xd8wpew74SZnvpGUDUvUr5mgQ1Q2YwAoy5Pr3yGxA11XOshr5M5onukPuDaY
         OkakvsyPxnvIULkQZ/ECDzDCqSi3q25T3ZUOgfyPtxgmYht8B35vSrSFmWTsC3jGsAwf
         Yzhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423991; x=1798028791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
        b=BrSRaSCj0f561Z8Avxqvvp7Rx8cjDEfpJ8qXWDucSQs1bYDiAUCO/Muy1RvEUeHo1+
         GlcXMo2fxI3LVpUztDaG9ww8EPegJ1dRfrDYz79ym8olzmS8V4iJejD5dQsMiYg7XKoa
         x9FNyvIzRcW6ghvLRw2Aq/WhNU5+eYydCWurUevT97KICy0WUv8CgqZa/QhuSnn6e5Yp
         JLdgBcO4HZbmJeXATT7iKjwGcibYRqdEXj2EbhQ7Lp40+SFP/r9ixToxipaTa+6w8Z6c
         ZVXgR+OvpRKA7A21zgz1oppfViNFv5xedhFi7cT9VQdQ8GGX3uN7cIin9eBY622PBBeY
         0IEA==
X-Forwarded-Encrypted: i=1; AL+hErF7RgKyyJZfEKnnIuMDjipcgcJ8BOJ3StuxHiaXGRwp/MIod0YJxY6blpbrmXjw4MrHQKxzUDJQojBdtwLy@vger.kernel.org
X-Gm-Message-State: AB4q+uGOC5AYyUWRCfMk60MS+eiv8ZqL4yggBTjx/fjGCTc/fw4keon+
	YKZV3zv4wpaAi4xRQ8p6X604dtDO6nfAbGu1BcN8BrfR6Ie9zeeTyh8pEFh1G2gA/+3VofzWDQS
	DIE6yDHM99tPJgTA1KHeqez+sPeUkjz4ZpjlR4uhfpFJB4ryEbe4K03BxPYiOSwVjXm3u
X-Gm-Gg: AZFdTZcwZDms7ouEqYnpL1+JDLdtaHVRC6+mZBLxs3ZX+JG7GikNcSJtxSlpEs7hRiJ
	XO+/sApj3GbwAm9Es8pJ+zWwhxthqZjlMI1fBqqYoaZthEoCC6hCWym5fyrhtoReuCxcdthUUT7
	oCQoIXoRUHAAQ1VWodzz6NpTL3XATP93yyOfVXgJTSQtNxNJirfhgiIlN8PIBVMrnDzz+HKldMj
	yXN0uSUdYOe7XkMpegmw9cKP+4VflJ4jHiiudrX4arKB/OBKfDL/xGhK5VIs/aGeIbTjzhGKJYT
	6DbqTwtYzT5Wd8qXSp5M5OVh6KYBxjHblNMMAHtWdWpX76TptBnlI8k0VEkzCFuLLxgF5ZjqYS1
	w+xrgGqUgrVDSYgFPlwfJYa99gSeXZj3kwXQSJ/eYJmDsXdmzuX8SPvmClhJ2MjRl9Hz5gEvZ0Q
	S94ECkS6jJAhCczko=
X-Received: by 2002:a17:90b:1f8d:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b94607909amr2244314a91.25.1797423991426;
        Wed, 16 Dec 2026 04:26:31 -0800 (PST)
X-Received: by 2002:a17:90b:1f8d:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b94607909amr2244256a91.25.1797423990599;
        Wed, 16 Dec 2026 04:26:30 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:30 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:42 +0530
Subject: [PATCH v3 07/10] arm64: dts: qcom: monaco: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-7-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b228378 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=03a50ROZyo0H9j-jB2QA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: GzsQR0EVtS8wUqod-80BSnHpLWLPc804
X-Proofpoint-GUID: GzsQR0EVtS8wUqod-80BSnHpLWLPc804
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX8EzKUsa57I/y
 ObNu7w+fo2JxDLi/68QGlsDxGfi8duQMlvIXIsTaUiCaSynjXJIM1Djts+GtS8OAOYsm/OoOh5B
 Frj1lWom8aS4KSnSVth/YwDLQwBhJJs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX9Jiwa4VkMh1R
 VEbEzRlI5iNQAM8Tid5G5bvdFah0TBEa4DgKwveR58VEw/lTuZbe/k6G3qAvQ/JnRruxOIp+YaC
 Y1ptvdKKCQbpURikeEUFsdQ8wWeEU7NU8AtJkuOztWaJpQRpatna/qcmYfNLpjhf/JFQZbork5y
 ghPSidFx4ld8oXMpH0yq7g2iYZ02aqqIXYovfdhO00n3PsjsmkkTHr0hGRl3qzKCcMOvKCU3A2y
 jfbAMJePH1SB+/+Lz5IIPRE0am1uYJL0qO0j/raYZNKAGfS3jIvrA0J5isBfwn43FN7dktjap4r
 6YeJr3RIfvwKExoL6SaA7A94LV4rD9hGoUlI8MCqiTfCZA8cFh6uZQpIqVmTnaxy2Fac9QEVHMZ
 Ynk12LIY2XhnHEMagNBZq57bm4CL+dz3+fENfXpjBUWuV0DOkPOBTgPxJjWO4NG916jDkbYMaPM
 b2un+iw7xtTb64Mwjlg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Monaco
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..c3ccbeb769c5 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2684,6 +2684,19 @@ pcie1_phy: phy@1c14000 {
 			status = "disabled";
 		};
 
+		ptp@1c80000 {
+			compatible = "qcom,qcs8300-tscss", "qcom,sa8775p-tscss";
+			reg = <0x0 0x01c80000 0x0 0x2000>,
+			      <0x0 0x01c90000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+			clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+				 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+				 <&gcc GCC_TSCSS_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+			assigned-clock-rates = <15625000>;
+		};
+
 		ufs_mem_hc: ufs@1d84000 {
 			compatible = "qcom,qcs8300-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
 			reg = <0x0 0x01d84000 0x0 0x3000>;

-- 
2.34.1

