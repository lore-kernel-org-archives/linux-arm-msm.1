Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145854;
	b=sYJbQpYLOmRPw8LymHStVWja7sDYG838pgH+svY0KE4v4mAUkkJN0qBR14vKebz5K9sX
	 dv+/eqUu/wW9p2WAQ6no1oM2cy08L0aU7k8SEYT515zjcm8p0eQaowiyXmEGAwa2sn7aN
	 K24IEtVErK6VEKXQJM1zTBt0adXPTZu5aSQZ+AqjDN/b6hmxXDTDVecEAxGQRADh3IFUX
	 fxnlucWSBhNUAxm296OVzP2NBb+ELuyyU17fase7EoxONe3IvusSKPeYwZZMsqasbq8Yx
	 zR9ZNe1HspFR3g+x9nlVJI5XuE36r6ImXeMWQXJZADIY+iVONel7uwKyo/VT/zCa7fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XzcAU8FY2HrCqWNAa/RroUH0vmNXXN7hhmCpGL4EthI=;
	b=N1JL5UB1r9z+1VTfBwQ8xlLhIQhoFgjx6FQoa+Dw/1xAOmQ/OfwNHtEwUs+e2A1dZA5e
	 GAD/RAnYH6pTaund5263XPYypIaKmlBR0+1Wlv3EMw+fDJ+BmAB2uwQGoG9lnjnQUucIS
	 CYjjbG/SDTsdFtR28eNgU77IOxluzYpbThLGzXx3fbouj6YdJkmolJ4yVdH6MA5pLqeo9
	 lg7Eu6Sra3QvsH2a/xloCeCLHIoAkztOdvTaBiq3hLuTS/L0QRHOFdCjC07AN9ltiXvzj
	 lPc1A7rFfQsTkdtHsXOh26XcryUYzXz6+n9FwWnzyxJrY1gnWkNpnvwx4Kl1SfvQpjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ixC1J8/A";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qg+5zYf1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CC8606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ixC1J8/A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qg+5zYf1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7W94283849
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 17:24:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XzcAU8FY2HrCqWNAa/RroUH0vmNXXN7hhmCpGL4EthI=; b=ixC1J8/AXxVND9+b
	89IFZqCmdzBa+glkVky8HRG8T/kZDA83znMipE9Wi2Bi0fPabWEJ6ht7ZObXOmZv
	lMYW8Eu8cSFSZ/lAsQd08UTQUXbGcDSbrufC+9Nr0FcdNcZMBtgIMsDXwQVrc0kh
	JXImOlUqrQMPxXCPBbMxwDrrWmNkXGXCLNGL0xE1BXmvOIOgs3rGARJE1QhZNjsM
	RrIw0Wq2Num9ha0NjislfCAJSNeHDvAQsWNgVa/+oA8sr8XQ9KT16Gc2kiSXZ2i1
	mQbuC5y5XUyNqeJG9nEfhPEc1ZyiN0hyCSbtqWnnBH2XtCb5mTeHta0oWFy5dqep
	M+x26w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng2csu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 17:24:12 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11856745eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:24:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145852; x=1796750652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XzcAU8FY2HrCqWNAa/RroUH0vmNXXN7hhmCpGL4EthI=;
        b=Qg+5zYf1NaXZC5GgNdvxSLqzfWEkgkIalEDqnblfYgjTq/jjDEkesRNO5YYiudhPFs
         oUcAz58udNfRinC1NIxlyGutLKpDXVfg8CiQG0gnomrxJ1G2PKC/1JaPBoc/o24+x+3g
         e7dzriGkTscRdHF9rRyO6vD3ocyTzWcU4t39QyZKMfCiT9yUSp6jUl8pIWLLydCDeBGj
         JRAFrq/UdKgJdNgSo4cdZ/rwySJPVd2o2qK2VXro4OxScHD2Ye6fHioYIggIImsHIV++
         O+Z1TQ6qxr6IdeI1gJLZ4OifjhCJn3hGKmatm6QFX2L+/6frXYbgVxoe808POa1kk3ec
         3sOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145852; x=1796750652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XzcAU8FY2HrCqWNAa/RroUH0vmNXXN7hhmCpGL4EthI=;
        b=D+s0FF1bcbeu48nYViU/hsAFhE/zN+mnD3UWOkmCkJ975UH5N3HKmZ+b2zZdNBDo3O
         DbkRHDuHdk95d/IoK76u2f1RiXlIwQ72M816wAUnay/P/YYnZpjMJk9dSPLfZOCVXaS1
         hLmMLuDXNFL6MLaoU5p5pW5l17ZzZatiwH/33Mmrc+CQcF60DBjEfennQdp53QuBGv6j
         h28+h8woNuSfWwVJ6dTKxfff7qYg/25kP9VB2Kan6q5knwFmQxMNuLPcN0K5RTGmlyHa
         kfxjxDUA89kShpb1HjzjTZI4pB3sqll63gvQ7iqqciMt/DD1hXI/vG/8J33/wp2qKoAn
         WsQQ==
X-Forwarded-Encrypted: i=1; AL+hErEs+0W4Nu9a/3cEYw7BZnQhksyjupFQ7EqHATuKd7Fo2sis1DJDck2mHKg0s35KNFcm1XqMJH+uOAft91wV@vger.kernel.org
X-Gm-Message-State: APuU4Z+niSHFeLPITqVHuyeLsZuMSDxcA8yLJgczr+QuaJmreMqHIV7I
	8nGXPGF4mlEdgNfITOmAwhjGtas0TXyG3IaPJzgRSfBgygPRVk85iSplxCD4SQ6jQI5/rx3iZ/E
	DE+hg07vV+1qXyMMeI2OK4xhDZdxrWs/cdXHGxxFNr+Ws+fZQ8QnPJTxLiWwthcw4YeAw
X-Gm-Gg: AZFdTZcLjew0eg7cgU3+jzUMbdg5IyG/IAdbXUfPrgGc5EXLQS06q9JdKolT3nzU4Ei
	l1D9nRVEnOFoHk+u4fLOZ8shMQ8Wu39MBXTB6wMf9r8RuCIyA2ZFk9zfRmCulWSbsaVNoK1Tge6
	vmYnDDK14+4pSBsqrglJLKkAVJXUG+6C+FaZ1ji7yKiHMFlXd3UANkWF6W9VKgIHtEYvq7HosnC
	O9k/nSbJ/S1oyDzbpDq9M/MBt7TE0ZA8mpTzeRPRov8udFcRZiftSYetp4AOFplmD1d4AR7f8wN
	NEeyW9sv0AiP9KvZ8thlfE8PqobWB/3tDPKPyni84XCv3LfHHM4HnAYEDyUD3j1F9VlmDA8pN/v
	XtVqMG/M0RLPnO5OQehlsbOh428BooAZaz31AuhMG1ZpCKQXe1mj0qoQaa8j4iFaaAmjReaNl1A
	==
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr38055703eec.35.1796145852237;
        Tue, 01 Dec 2026 09:24:12 -0800 (PST)
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr38055670eec.35.1796145851676;
        Tue, 01 Dec 2026 09:24:11 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:24:11 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:26 +0530
Subject: [PATCH 6/8] pinctrl: qcom: maili: Add gp_mn pin function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-6-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-ORIG-GUID: 7tsWJkF8I2vI6BKrGvdU7c4YIBvDPQUN
X-Proofpoint-GUID: 7tsWJkF8I2vI6BKrGvdU7c4YIBvDPQUN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXwSqjYNZSnSs1
 k8PjWhJWNbDWXN9p7FvUVy70hIbPaObAxgOBR4L6zjbs6ZjxVcn0cOAVr8wlBadAEpVvhQk2pRd
 daMW/1AuwNlcVgJtPPPC8RJQQSg2nDVHAO7/KQ9MKOr4fap3rIOgsgU8J8Uqs3pKDsOJD63QsFz
 VzfuOJxsaboze52Eav++2iubhnEqX9CHcgP19IpTyT7vpbboEGJmrIybxod1dfopI0ovL18Ho2S
 5pZ3km35btF7eK6Oze3j3dYJ0pWihcN1szYBoECQW0Cvs+1G3bmgUuARQFi2D3WAN+gIgovRHtT
 1Xyy01FWTmw7MUTw8/8zhMMDUy6OAaReY9bfVReLCzbyiddSjW5Iy8B6OwNy4Y08iR0QULFnT0T
 UdCddel/pqD365X4KAlsOmjnXyKUfKPmvWHMnyB+FyDGRJWqsoispCpRyjMnKKZB9LbamTi169B
 rkLA9XvmmINkHimC3HA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX7jRg7ytS9mDF
 EFYLrUSCNyTH04WR8rs1XmE5Wm1ciUPSezTntnkvRRC9U9AuTG9kuTwcHGM5zlKk7ZuSX/VzJYN
 xgne+QpRQ+Nkz2dTPyy8s+XVnSaJUOQ=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0f02bd cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=0A59xiSIWD2Tb-QQX2EA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function so the GP M/N clock output can be routed
to gpio53 (mux selector 2) on the Qualcomm Maili SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-maili.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-maili.c b/drivers/pinctrl/qcom/pinctrl-maili.c
index 5b75994134238a263856ea2c0337ac196867b767..ac9ec1a57ee7862b99679c4c3eaa1360e176b48d 100644
--- a/drivers/pinctrl/qcom/pinctrl-maili.c
+++ b/drivers/pinctrl/qcom/pinctrl-maili.c
@@ -594,6 +594,7 @@ enum maili_functions {
 	msm_mux_egpio,
 	msm_mux_gcc_gp,
 	msm_mux_gnss_adc,
+	msm_mux_gp_mn,
 	msm_mux_host2wlan_sol,
 	msm_mux_host_rst,
 	msm_mux_i2chub0_se0,
@@ -828,6 +829,10 @@ static const char *const gnss_adc_groups[] = {
 	"gpio18", "gpio19", "gpio20", "gpio23",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio53",
+};
+
 static const char *const host2wlan_sol_groups[] = {
 	"gpio204",
 };
@@ -1229,6 +1234,7 @@ static const struct pinfunction maili_functions[] = {
 	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp),
 	MSM_PIN_FUNCTION(gnss_adc),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(host2wlan_sol),
 	MSM_PIN_FUNCTION(host_rst),
 	MSM_PIN_FUNCTION(i2chub0_se0),
@@ -1376,7 +1382,7 @@ static const struct msm_pingroup maili_groups[] = {
 	[50] = PINGROUP(50, qup4_se0, _, _, _, _, _, _, _, _, _, egpio),
 	[51] = PINGROUP(51, qup4_se0, _, _, _, _, _, _, _, _, _, egpio),
 	[52] = PINGROUP(52, qup1_se5, _, _, _, _, _, _, _, _, _, _),
-	[53] = PINGROUP(53, qup1_se5, _, _, _, _, _, _, _, _, _, _),
+	[53] = PINGROUP(53, qup1_se5, gp_mn, _, _, _, _, _, _, _, _, _),
 	[54] = PINGROUP(54, qup1_se5, uim1, sdc2_rclk, _, _, _, _, _, _, _, _),
 	[55] = PINGROUP(55, qup1_se5, uim1, _, _, _, _, _, _, _, _, _),
 	[56] = PINGROUP(56, qup1_se6, uim1, sdc2_clk, _, _, _, _, _, _, _, _),

-- 
2.34.1

