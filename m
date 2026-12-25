Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182569;
	b=p94iClO4San01bie/qiMLGc5Fe3UpUCvt49FBdK44hl1Lh7dIrr4ke6b/gvP6VQupv6h
	 LabRTN253APfLrFyoDOcyjLcaaGsPTFpDAOm49x91Apd/7Bv9OqiM3/hmahcXP+jb1ewD
	 wZ+AoIYOsX4SOcgZ60/fNZ+Fy+Bsd2r3yJb6rjVpXozYlw3h/aHgxYgzICnRlKn8SPKY8
	 cwrekmEEqS6q/bOuTQiVuQnEirJYZHo7EaCZaRXFLqIRsE8lZTy4S+K6PUWmOr56xkrgm
	 iz2QAngxlCq0vgdhe3eV49sONx5IZQM0Qul/Ck9WD9PYCtW2oyqmETHs7aLBhH4rsTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jfDbQV229NKW0OVPFw+01JiiNk33Mma6qD7jzaxx0jY=;
	b=zMT5EWQ1roGdFNDcKPx+VrAApP+MKoMb3DqEtMTlLnrDdG4wQ5E0c8rWgwyCHE3vCXc6
	 8LnAn5QjkF4Zb34TrlWmVkY2rv0bs52J01uYCDYdkHpXoYqHbZjGpf3iFtJLVjXWw50/4
	 sIDd+IaqHR27tbZub1QxVhv/bSyJrJXcfUuCEbMgx0XjHY6C6DpA8M55UtHonZsdlUm6k
	 TITkHDO8qHbYGPdkBnmlznUOxz0GU1/Wd9OXL7R8oNMYKe4f1jWnLFO3XPIMaCfP2yrax
	 z7p7LonLavFvZIU5a0TlnYSbi+VHv5W9Zzf8iB5gXbppxuIKj+ZKZa0uNm3VY0d30kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4dWrU4k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X07083eD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1B1606A320
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD1B1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4dWrU4k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X07083eD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41fVZ3195211
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:09:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jfDbQV229NK
	W0OVPFw+01JiiNk33Mma6qD7jzaxx0jY=; b=i4dWrU4koG/YhUaOMOu7vFTSvhH
	8PBXrpEe70tV1r29uqeuurM1SsgceNyMzMqrkZn4/jdZgCjM6qa9pfq6EE1Mules
	5JC9kORUbqlALnFZPmRBd3NYOZ4dFbFpiGhxJUR0Jaga277dAwx5BpsuZXGv78U0
	QK8bvzfcsJ/F1Omqgut7ZKNXsEIeKBgMv8k5OujQ9ILks/2Aub+tiQyps5tkzUkv
	3l/IPV514IgMDC5yXscC63/YXRXj9jf309wKe5x9E7Bc/5MsZ/WxS0T6BmcxLJOP
	fChjp/FTqNO4uK4VBGtXIAC1pFdQBm+0EyAj+HuKuq3JWhf9qvXDWSwkwGg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wagwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:09:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aae88a7b5so10885847eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798182567; x=1798787367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jfDbQV229NKW0OVPFw+01JiiNk33Mma6qD7jzaxx0jY=;
        b=X07083eDnyKXYlIVPbev+EiOyUzJJv0DnBe/r2eSgBdHhT6ItmStgoFWoGeBy8BIP8
         V76GltmmTg0SLxUqQlJIfvk91+YOy60891VmQYJLLad3N/grnXBKYq9GFFW8GjGyQjgF
         5csNd1PtoikZ7cZRZoRfc3Ay/9fhpcCl3IG+6XUSirKmvsHoQ09Asz6nN1iIlb3ZIJ4t
         briPj5F3bFjlMvntjMYdwNDSX27hVyaqSM+8RRNjuDtHUk/q9frvrB9u5HDq9IwVupzY
         DPwdDQWKOz0U0BVKGrARWB15NL94ZSkLqcj0H0cRdx6gVC/cjF5T3FKL6p0ZSDOvBBp0
         wJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182567; x=1798787367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jfDbQV229NKW0OVPFw+01JiiNk33Mma6qD7jzaxx0jY=;
        b=nIabmwy6RYaxJ6zVYS5rHtuJzimKcLauukvqdWK09ZRQ7Vryud3nGxMjy/UuF9B0vj
         +Pv7JjOZ7AmO5wzPVWczB9vECETi8ZMvDZyV3mgMKIc7anKWul2+YolkeAagrLwOo8rz
         pnU6MpvQvhcdZ6IvuQotoZE74a0Us/I7dKeWuxgtK+UQmfsn2N5f1KyHpby+WXhsO74o
         84H4fl5tCb03ompZUlaohPt44dUAPgtbXCTNptRYTyaWcdcF5cvDbq+WShcOIpGuGf6n
         Z291c2m1wxIlhFy3ccxLkLDHUk7UTlgzBL3e10CODfOQQN3gaBQw7rvCisZNXKPLF3Rh
         LExg==
X-Forwarded-Encrypted: i=1; AL+hErEAZlOtANt0W2QdCh4cxA9GzHraetoexIFDpbDAx5AO79z35xODNY5/gTMdQuPjK7MMDEewG6t9myFFc5Y9@vger.kernel.org
X-Gm-Message-State: AB4q+uHRSPk/Auvq/ZBmF6NWlWM1CbKu8IJVVaiqHzG7MyuOfVY6tb2/
	DbTUvVXqfQOd83bjAjsA0QM3qdvs1NdZ9lK+Uu72CAvogRZ3BaWwSMiwPoiHvofsFE1vS/rb8iH
	u2bQVs9R7DqbFXykb/paHZr0+Ci5mF2HTAXQ9x0YvkPybsU8ZKEhAyBu/NUx7jqJd/iHu
X-Gm-Gg: AZFdTZcYgpywNZjdb+FdYpTEC2SZT4YbnSMx4NuYz127kx/CvRPDpEZyr3wlPFdHNLQ
	D7lc2pkyVb2KkUOP5brUu0/mn4NITenu8SYi3RN2DAK0heaC7y8H+pFlbe6LNIT8+iqItYUdfku
	YvbwiQsRoe6c5VaP/WOCLMOeeUnRSOVHPNeOwJU6sVPNkpocLEutdWsMk6Pk6W9M16LRZgp38MT
	BGfOABXI/dQKAkvEweR2R3z2i2m/yQOCoezS9Jf0tAKZDefSh2BGoMuMKW034jekmdCetPMpvla
	2HgJ6Exef7aCFzemxFhzY+g5CruZA+Xsogl2uTW91LZ+vHMBQbZGpOAVJgmyrmtNe/VabYd+it4
	9XcsVmijSsyk97sb5IJhnz8bdRWdzirvZHwovvzt1A2pNiDfX6axos8npSIffwbV+pFdJOctXjs
	x4t0JxFLpzWs60X1n3LBlIyj6pXf5h9KLHO9xBmx59msk=
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr15293088eec.12.1798182566902;
        Thu, 24 Dec 2026 23:09:26 -0800 (PST)
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr15293059eec.12.1798182566399;
        Thu, 24 Dec 2026 23:09:26 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm6031971eec.13.2026.12.24.23.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:09:26 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 3/3] arm64: dts: qcom: nord-rrd: Enable eDP0/1 display output
Date: Fri, 25 Dec 2026 15:09:01 +0800
Message-ID: <20261225070901.1302584-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
References: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Vs9QEo9LpL66s_57lcuaan3r3crREB8c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfXxa/dI+pVEo4F
 biBZxVdVCq7CPw4bUfwu9opLV8srmJkOLZiN+YJ6hkpPpQJ6Hf7NmtFtSoDiNpG831N/O7cYzfk
 wlu7V22sIpfJcYf35QnJW6V371vABC0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX/mD9n/OwXes2
 dqh+isghCQcEJ9KbOdklfYKVResJqEFvkyw6P7QhCRKVqUD7Rpt5163g6HPrppreNF0XrJfjA2z
 WcmEzk3mS1u8RCvv8UMfGtxYkq+4Uq8HSKdPJ9dIaJBxdI4EibG7O4dSwoveyJ/kI8BehElzzoU
 oqk+Uv4cPBAoH+Jq3zR4VwYfzNlcu81H8M2G0necIO6b+lz6W6gxYZhM7AHj+dqVYKksp0gS5A9
 AQEyfVbVjn9woCKV7T1RD96HnjDaSSpKAkXd+VDLNgumMoLX2mftLXeL40Qs73BEzZtAguBfRjo
 CsTWONURYAS8PtCwM6tZa3XDMyenKZDveffcg8QEyVuJ05aqaficks3ogNYhWBOOlsBzFca2icI
 298YU0OJfrC5umYnhAYwLxYW/touAp6N5ML24Baai39vw1yYYUwhlJg5aceOnHkayYRNuPEK6TD
 GpiBNEFXyN0o3KZQn4Q==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2e16a7 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=UC3133FenRHOfqtEnEEA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: Vs9QEo9LpL66s_57lcuaan3r3crREB8c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250028

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Enable the MDSS, DP0/1 controllers and eDP0/1 PHYs on the Nord RRD
board and describe the eDP0/1 connector, its 4 data lanes and supported
link frequencies.

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 62 +++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..b532e0e6ff14 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -68,6 +68,30 @@ bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 		};
 	};
 
+	dp0_connector: connector-dp0 {
+		compatible = "dp-connector";
+		label = "eDP0";
+		type = "full-size";
+
+		port {
+			dp0_connector_in: endpoint {
+				remote-endpoint = <&mdss0_dp0_out>;
+			};
+		};
+	};
+
+	dp1_connector: connector-dp1 {
+		compatible = "dp-connector";
+		label = "eDP1";
+		type = "full-size";
+
+		port {
+			dp1_connector_in: endpoint {
+				remote-endpoint = <&mdss0_dp1_out>;
+			};
+		};
+	};
+
 	/*
 	 * DAC_ENABLE gates two load switches feeding the PCM1681, one for the
 	 * analog and one for the digital supply.
@@ -633,6 +657,44 @@ rtc@32 {
 	};
 };
 
+&mdss0 {
+	status = "okay";
+};
+
+&mdss0_dp0 {
+	status = "okay";
+};
+
+&mdss0_dp0_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp0_connector_in>;
+};
+
+&mdss0_dp0_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
+&mdss0_dp1 {
+	status = "okay";
+};
+
+&mdss0_dp1_out {
+	data-lanes = <0 1 2 3>;
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+	remote-endpoint = <&dp1_connector_in>;
+};
+
+&mdss0_dp1_phy {
+	vdda-phy-supply = <&vreg_l2h_1p2>;
+	vdda-pll-supply = <&vreg_l1h_0p9>;
+
+	status = "okay";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;
-- 
2.43.0

