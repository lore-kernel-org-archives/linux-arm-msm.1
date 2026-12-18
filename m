Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591107;
	b=MAwA07qWI85WrjlBTYGFD9enZTQNP8LA//POMvdARHzfvWARz50thuTnSGpZsD3mcV5Y
	 LdcYu4qxCtciRtY9LbLgBsrc1FS3eLZX9D9BeMCzq5+IpkKf7PKwXAeKSLEQodFnkZnz2
	 G25nC/JAigEOXmCFhySPdB3lMBdk+DE1FfbRzmR6L6mUS4tJebck3NU3lekyzptIqEc0O
	 sEv+Q6sMEdwpwUH1GZwBvbQjMikFARAvhh3tbczD+Wq4z2g7+UkkCHzRGnEN9g22BO8pM
	 Q4KlIkZqWcOO/wEQFUFbUcjrCYuXaf6EZbFVIZmZ4TuanlQCgfYSAsz2B3i1ZJ0JYig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591107;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=;
	b=ohJwdY3cpA/ThCu3z0o7A41o5zqc0gpwyKt5+SGPM1X+VDdqLYqtOTx+PwBJWeheOYGy
	 YT1dugzA4Mu5UUW9IISbUaCeBB0elD5JLJTyMTETsFKpEIoyHQ4A3C1RiuHOrs8+7gA5b
	 4RK9Dt0NhJbZkIEyw0ova9YHA68dP4y1kO5JgOoRaOPLp1hXHZcaZzXWlIAm8hE6NL7xK
	 olX7Q7VEA1zj4H7xObJdqvuG6gh2QW6PJMTls+mRoh/PlzPH1jsAKSRqhdx8RRtV4nbmZ
	 6zoZUUA/qsxOP8kHg0IpiAnLVDzE+wGjvSUtdZk9sU+a90WPsHDRgELgWlhRvJZ9tCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaoKvsfb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRr6ttly;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF352606A339
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF352606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaoKvsfb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRr6ttly
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0pE923019
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=; b=SaoKvsfbcKVq3SWL
	JyMrx6yJw2WhRMLRd9vbihInQfXaSoDDzWPUbOPNRjgmBbSp0XoF3cgAAqXyVWJw
	6MW/Pp9iKPTYMObjYJd1pgsIEV661o7QN9uislna6B8tvJDzDrq1Ej1e0tqw4k7Q
	9jurIUa3FswBPKBYywIfVU1eRc5CpqRusHBkp4GXCSiwNkkMEhdss58KMco+Iwvg
	hK2WaMMn+M+9BrcsxbH5iWqoowWcss7F5K1BrkiCNB/eo1PoHh970849pDUeY/jc
	jBPs2Rb1VCKCaXWjRT8b+L18at3Tma2PFP7FPVp8VRZfqmjRO/JZ2/MJ+k+BPSdR
	wYS6gw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu7sb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:46 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e798e36558so399384b3a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591105; x=1798195905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=;
        b=dRr6ttlycn1k4NMmdMApYl4nRJvCr+XvlUc2kFW+CbFcMXckU5FreUwJTbY7aHqKmq
         X9sXERkUUcAN2FqtoB/kaE0sUngOFW0VdZqS7mhuUl1CT2ogIFLKnPn0D1GrsLB51gZn
         oTOnEa32eDrVsOAdRq55l1ICZqYWZlN0gAQm0EZNPhxcoeQ9e6VtMluvd1+YJksHKtpA
         apohm9qL115pL/hCM7n4Xjt3KXIavJ8V/v7anqcxKnsf5w9SCjJjd7uBRTmaWWJpmUe4
         /gS2VHPHj3ZUiPzp3qu6zcGKFHShuGKsRUDp/958AAtiOh/z1DIxKNiE3EAtUKBMxVkY
         C4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591105; x=1798195905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=;
        b=VkVwZafg06zwe0OJvCZdY+28pvgc2ni1OkA7ZWhIS6n9EtTRjr86dIC7IEqe+KvbFu
         z05ostN8LezhC4yq297f/AYsNJunyd0OvNqeSnNmKmFanFy2k+9cbIFY3KPLp/wrT8vJ
         ySX52fZboRQPfVfWOI08t2qzNJjQlTpmwPxBFvwctf2/5wBev91YGyXIGMqr/RkRoHxr
         UPelHnZrohM2fVBXHkCmnXoQl1I36KkyAtSaCGlLgXSQNBRxU+evg7Gp2tmeqMx8aMRA
         IgozlhrY486Mv1Jis+JBZeXvXUEVgNo/TkzZ8/Ro/CZWQAU1UGJqlsfxkKD/3ua0aXaV
         WjGg==
X-Forwarded-Encrypted: i=1; AL+hErEqPdCmyJR3tuQxMs0vHwzbkBzsIeNA+sD+DK6EgEQ8SDSDil0JwqXQaOZU6rTfUMRxY0wfVvFu9GwfTtXB@vger.kernel.org
X-Gm-Message-State: AB4q+uF1Dm46A0yn+alo84LvukFeJBf8iqs2+zq0+tFnhr+i0Z9q1XS9
	hOHv46Z5o88JWnNr6xT5UpavsCCP2A/V+iphPtKy3qpHIxUIodYSe3DKBybpQpeW/pn1rbNzdo/
	sqRXrn45UXcE68BfqAz6bdhKby0vUUAww1WUUdaSnmGCWMttnU66+bR1s/AXVO/G2/K1p
X-Gm-Gg: AZFdTZe7vWuZhUkRdE7BBIDkMmxr+8GdbWzHTGnBn9G30a3+u0xFP8KI9Vcd/gQQQRG
	S4S4WX9Jmeb5HdOvZC2t1ceEtw6oo1FaT7a3ANDU7jD6qJR4CoPwyG2Krx87pb/pRhwxX3jcoOn
	B1WxO8K1rHQcMri3twdLeaCOQqEHNa0B6LNcm9HW6MLpipJX1Ar/8f201A/BS+deBOJiracbM85
	tE7o2NVmDjNG6txU+W/XiYVrXv01r8w+MrbROBHGfR1k0n7YYElTx6Vf3eUMLEXOGxyCQZb2fb8
	pe89PhLV2/t09ZYIGReVVGaWZF0jBR51IwZUPPy8N4zqBoPDvSfULRLwpFW008CUvwvV7qxXhFP
	5InPg3kquvx5MX1k2kZ3mvQ4Zi3hF8qwv+kaV0JwMV6UEKP1ql7HVzajBErTlwUqPP/TcSfLM8L
	fnANIV8A1tKLW4EJw=
X-Received: by 2002:a05:6a00:1bc6:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f188dcc1e8mr3705100b3a.32.1797591105377;
        Fri, 18 Dec 2026 02:51:45 -0800 (PST)
X-Received: by 2002:a05:6a00:1bc6:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f188dcc1e8mr3705067b3a.32.1797591104800;
        Fri, 18 Dec 2026 02:51:44 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:44 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:14 +0530
Subject: [PATCH 2/8] clk: qcom: camcc-sm8550: Add MMNoC voting for camera
 titan top GDSC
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-2-b4865dc93199@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251042 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: T_xtBcwV27dg1RvXHeAqiHeG444UeHto
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXyOHxDR27OTsN
 O0tcxEBYxGLESIYduHD3KHwlIVkjtqe5/3rxSXW4fMAPnrODGDClAcP1erNKQQ4q2dwGGfJHNjs
 HanymU3gYUXXWou4htj+68lKD2mxpEVI4iruFAwLa5PHQtzkImdmtsbAe8xmo6hciztopU5k3g8
 gabMSfTp/Z7NG2PjWj4EtS5alIbiJqnmotRMo7cJqcouBfit35FyC7SYCpWqm1hgYXdCOoRi4dJ
 uPM7xPE7nWYZKua+6edhzIbD1XLdwGAlAOoW5aSCvsppBnsPl+RP+se6syVO6lgXM4pBi6vI7M4
 XRG/TQ2wiar1Qsqn7mtS+YyOP52inwIU1S2A+rbfwak8hOTxpAa0XppIZDe9clN7lKT6kSmIyxr
 +69LHNKWwIOPGzxH3yAnh1OiswND7hiEHqLPECc5SOx+kcQo+jGADNb2si8zM6J/wH+I/mUfXDp
 dW3ZIqhavGYmjzDGX8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX+jxTKCm8HllI
 zx5/C6bDkvHKpBR79emRD2ODlssdtBUYIiL+Y83ufU06j9rvbkV/TbWz9BZnnJiBvizZLE/UyLh
 wNET+OZHfXlAEtm88QKOj7cq+vP3JAE=
X-Proofpoint-GUID: T_xtBcwV27dg1RvXHeAqiHeG444UeHto
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
Fix this by explicitly voting for MMNoC bandwidth while the camera titan
top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-sm8550.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-sm8550.c b/drivers/clk/qcom/camcc-sm8550.c
index aaae5e6719052c6c7de33d373bb152de84fd0967..d47119df2f39123ae6a2ba86c37db3231c6d1e01 100644
--- a/drivers/clk/qcom/camcc-sm8550.c
+++ b/drivers/clk/qcom/camcc-sm8550.c
@@ -25,6 +25,10 @@ enum {
 	DT_SLEEP_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_BI_TCXO_AO,
@@ -3319,6 +3323,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct clk_regmap *cam_cc_sm8550_clocks[] = {

-- 
2.56.1

