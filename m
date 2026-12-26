Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316464;
	b=1pv/F7ZJoNTrVr9NARZvJvbEaVliIsLLBs2gLS3PSh5mkz92qL7zZr+Cz1pPFdQ4WQtj
	 B2Tiu5lWGpwNlZcNO0IMxubxB/g+DLOGNdK50xX+f4YHPHvYKHbuE8b37EX6DxouS9R3N
	 rcHzWragmwX03x3M8nqUQXcTh8iS8rlQAvTcq0vF7C+yd1XBuYERBc4sCvpYkCRBTWKIN
	 I3LtAlxJf6Cv1Kk+20tt/MfQPpnGzq89tQlHW6UMQg8WyjpEuXploaAshWi/Z5ADzSEW/
	 DlX+eSx6Omc4aVYb3ariHIc29swi6IbVJvEF7LSkmdkF9hWMmyijR0AD0LuqlQQv3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5JRq3hbs5yYIZyG5/Y1H6qjrlaven2OWiccwkND+wNA=;
	b=ctx/rr4ke7gVNfUgyUo7JX2LVeAUTVZnF89r6yyjzxjIWNte4KR1APLDilsIdkWawZDD
	 EmYr07XQ8ExMcXB/yhOhXwnb6OCq9rV5GedI+6k4WPlnMarLMmv0Zyi4GaLpk9P1JNHRF
	 FZAURwUOVqVXM8GMe3rPUKQVBdJxZFTW1HekUvpaiZdwet3sY1USfBEPd6boVB5Itc6oF
	 GOUNoyuT5HALeygr/fUd/L09ItdzFIksm3VThCmcwVisAesrR1PCxtCaRqxJxybrXy6KV
	 30Qz9d6HfJ2SDzeUbUuSfuit/g/Gs991aV1a1rgTzD2EJIagnnT10/wj0EbzOHUE5tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rw9ilE9I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cJ6J+EVK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60AD606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rw9ilE9I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cJ6J+EVK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQIVNiW2125450
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:21:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5JRq3hbs5yYIZyG5/Y1H6qjrlaven2OWiccwkND+wNA=; b=Rw9ilE9IHweEF9Ra
	OJxHWMxiBwoBe8FirmJ0DuUCa2b/eLEs7lFc4wb+HmzwXO2tU4KkpLnw8eNincxb
	NgpJpIu9qBQiWWj5fYFDDd+8xVeHrgUKM/S8/Xa+GFoqXOUDrGF4krqmnzHkIDFh
	AnFsyLD7M1MM2waQBM6xI9RNU+2tHsWBGb7jBR/c/lxvwz3LBWYTCGFDqBFZLWO1
	n0rAgWIqHDhVz9Xacfb9d6k1EnPPBpaufqdt4Btswhr6cWGE1dsn6FWG5Few3l9/
	sqy8edLhasl5/X0LqbxTw6ko+Ix3UdBb0FYYAp3x3YBmuMQvZc51d6gvdXqJMDiz
	GiRYBw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0s8ud-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:21:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c91069873so806688485a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 12:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798316462; x=1798921262; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5JRq3hbs5yYIZyG5/Y1H6qjrlaven2OWiccwkND+wNA=;
        b=cJ6J+EVK3ygYpYhAkdNhueOOx+66tjXoezthWKWuZb40xeL7tSKkkhPnwtBM6LeQxG
         xAoRHuGZjTf3t0V0HyxYu4ItDdgd1L4ZdXP48wk+JEJHCSLfBxPs30EsLFeZ/kHiA+Ab
         xhs90WlWhmCE8PYE6HAYpQNEkrPufhLadas6sxvpBvUlOVizrV37XG2yW9gCjlQmSlhu
         hfkWptMy9RqncHJXmhAHYyZomraCZ60rFXVgYMByexAjoyGO7Jhp9as911oqV+el3Xw8
         vhVRqHnLSaNblLUh7YYRd+RLJnBy0feyigUzl5Hiv5tYtzpdLI6FCTIn7XNWf79Ip2wu
         Onxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316462; x=1798921262;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5JRq3hbs5yYIZyG5/Y1H6qjrlaven2OWiccwkND+wNA=;
        b=QLCu87x/mI/f5Hlv2Kf4v4cGuP7wLmQFJ1MaG1ZDkx0AOHcGJ93FuFobwqe9eYiDgC
         2S5pBB5jT4zLvqaTu2goXjJ0xJIcqXRw42e4ZjJB4xX5aOyB8DhldtZMCerSDy+WCcww
         yutzcdDaHcrNYB/TebM7sXa9itHxw8GhNYNdD3xYBlV4AloO3i8cvYUw1RhEzWOippIl
         ZDWCEwj2fA79lvtGl0kxDqVmIN8vHjZcwNoDHb0S1ESWkfJt+TNxo/0qgkwPaDClsLmg
         gKCJpoOOmw7qCMZQuZ2ZQwSmFHEHQ87juNDiL647q+PtiL+ykAuYpwFinN5V6cvFfPHS
         tG+g==
X-Forwarded-Encrypted: i=1; AL+hErHdJZeS3mo9Ult6oeglli4MIu0qhc7keHtslAPzGGA9VX7hDqScstdpDKQzAD4jvbDBZdLL6OdQ5yir9R1C@vger.kernel.org
X-Gm-Message-State: AB4q+uFq00E0dpYx1couAO8KuIumuHBoR8ldhogz7z3FXoAFnp/Mnqmo
	3GHf4DCLwgtogefTtkP3RJYE4K7DAqnSMcTrEfu8XMEUKuRQgcxhIavZtCdPS025DhmNmVHPDAc
	uCDn2sCnbdjezD9BkN2GqdUwDjRGZPiVbXKbhXKi8OibuM3Nj0ovucQSdV2eKZKUXJTm9
X-Gm-Gg: AZFdTZdlsFW0V2oDxmiNSC1UtLQ6Gm5cGERKfPQu80+AuslddwRpN0CDD2tVp2pA05q
	RTkQq+GcYNPIh+q56LHr+7j/TxRDsR4McsAe662630R4FIl6p59j8HGlQ2CCJ5+1JiGxSJb+UTq
	xD/fv5q07U/Pggv8i6P30jl8bfQTJ0f4i2ojzStIVW65UyhxEU5OPMnzMZvOVgaB2ZmD0OlAthG
	zY9MOgWs5tUgZGls1+tELnbGc+Sogjd0LSEm+9YcJBVwpH5/X8CWrr//BC10O+89JwNaLz1IHqA
	Gh5la2j8U8J0EOlTWOpUBvqAxAMNes8oUWu+hvZHsL03hJWqx1SVFgoDhsZ7uO2w1MF16y2JWT2
	/5CZb54IBP1YaPpk2hPTn5hdI/wUOYFjPeQEI9jYOlJowixuPDlUhjwZOcH2S7F8a0EjjAw5YWQ
	iaKzyOMaAcS5F529JHDu1cM8XyjhzW7J6u3uW1n46RSkghDzsAq85oHq8hQ+2Je0JrSvPl86K7
X-Received: by 2002:a05:620a:199e:b0:949:c60b:7b5a with SMTP id af79cd13be357-9562cca591bmr2805847585a.52.1798316462092;
        Sat, 26 Dec 2026 12:21:02 -0800 (PST)
X-Received: by 2002:a05:620a:199e:b0:949:c60b:7b5a with SMTP id af79cd13be357-9562cca591bmr2805843585a.52.1798316461642;
        Sat, 26 Dec 2026 12:21:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea270e8sm4287792e87.82.2026.12.26.12.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:20:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 22:20:50 +0200
Subject: [PATCH 1/2] arm64: dts: qcom: sdm660: disable the CDSP by default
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
Message-Id: <20261226-sdm660-cdsp-v1-1-c3d66a1e2ee6@oss.qualcomm.com>
References: <20261226-sdm660-cdsp-v1-0-c3d66a1e2ee6@oss.qualcomm.com>
In-Reply-To: <20261226-sdm660-cdsp-v1-0-c3d66a1e2ee6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Nickolay Goppen <setotau@mainlining.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1077;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=N9xf7GfArWRhDhcraLfRYGwmypOn/1jwmVh+b9IaZds=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aB4uL9l5vYdj33rF8046FUyKIdO+RFat655h+dkZQ7f
 9eXDVYKnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYiKcKB0NvJWsUp2BaarH9
 Wq3JxyW2h/wqXymyTeJwbJjTAVWG97NbCx/a+GTp/GtteOx1XLYoocJ/h+KhUuZds846Ssfr7D1
 727vab0FMogyzDtvJ9VnfN759y5mazftKo0uImVFK7F/bK0u3exa2L1mYOl9tzrPU4Nh58K3g8U
 vtvHU/+E9FRK3puyVoEaMYs9stpWI+18sfmipv3FsnWuWkWxRevluwVOFY1dukZxrpEZ8693Yfj
 nz7666UnvnKpYun37LwnmQTle3UlKPMot8Xq3Befn/v3B+blk+/F/3n+yk+J0Xhc3fOnzv5bHW9
 Y9Opy+ev3lMMuMxe/ovDortItl1FfOIKRn3/dHZ1hwl7AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b3021af cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=2kONMH5jI0X28m18EgQA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfXxnduWR46p2Ca
 GLGYfmttPDlVa2Vugm0EguD2Ens/m/41I2wfFDWWC+J7Jt/Qr9AGlftL1IyXwQIzPRVcyY82NlY
 VKMSosbzEMTB/FgT+nRz00hyUpEfYElfUgLrZDiOyI97UwOnjZYotxTRiFP/8AdlQ9rsvGhqvy5
 zUc9aAVr9869iDeaMOBnVW7KSjjzNhjqtEgjZEj8MjDlJnvBXwsyBdsZjY3+kQ56WcmpYyafqND
 qkeXlZas+oUUKo6qkzBVkNVx811BTbiWRFRLhblG9FwoG0KJ8lfhMO2POk1rRVN4EgMWRcW/Z3n
 GqE9D3TR2msZbi1mrDdy7mhd9Afc6cLOwrnmQoidgAOPuSURLueIy+SlkkNtsvwY8miUe9ekBKb
 kZEVSaeqbiY8tOfJpW7+KbKJJ/xob3IyDIJs+9oUHzJj1eM+LMCvZI9C+Z7oN/wsWa3EPVntMxe
 nVHKa6HBx80VVvgOYJg==
X-Proofpoint-GUID: teHf0k80bpIJai2p4RXS-GqM-7F5Ii6m
X-Proofpoint-ORIG-GUID: teHf0k80bpIJai2p4RXS-GqM-7F5Ii6m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfX9FNOH71RpJn4
 +E1YUOYZQUnIYCHHS1UoomvCygjO+eyvWNM1WyOBVobneQoJWyv94Q3G2Chn+D9iKhP8A/qXadP
 ruP5eD3GVql5pIoYqBmiXHL8+K+3Y9Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260081

The CDSP of SDM660 is enabled for every board, without a firmware name.
The kernel then requests cdsp.mdt, while the CDSP needs firmware signed
for the board, so it doesn't start on boards that don't name it, such as
the Inforce IFC6560.

Disable it by default, as is done for the other remote processors, so
that each board enables it with its firmware.

Fixes: c0c32a9e3493 ("arm64: dts: qcom: sdm630/660: Add CDSP-related nodes")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm660.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm660.dtsi b/arch/arm64/boot/dts/qcom/sdm660.dtsi
index 0fca9662c64a..46ba375d738f 100644
--- a/arch/arm64/boot/dts/qcom/sdm660.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm660.dtsi
@@ -336,6 +336,8 @@ remoteproc_cdsp: remoteproc@1a300000 {
 		qcom,smem-states = <&cdsp_smp2p_out 0>;
 		qcom,smem-state-names = "stop";
 
+		status = "disabled";
+
 		glink-edge {
 			interrupts = <GIC_SPI 513 IRQ_TYPE_EDGE_RISING>;
 

-- 
2.47.3

