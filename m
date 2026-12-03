Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288656;
	b=bQNAwCg6fnl6DrJ2cNFGfq8pTqEqApqZP+SSUpf1iqCY46j2+kZuZ6i8WzANxDriMI88
	 9lSfrYNOkcTqv9Up+MM27EslhVBCsR+DzfhW2xeZlvGoln13QORt7m0i8zn2UpBLwBRpa
	 tJgnmc9tB21mRBaWuB8VUfFgj5wfgzAzzblg8/ZAy++sPx5Q5E8sGJoGAuywxFhuLeelT
	 TPa2jnuSKLDd9IC7IDxa/9e4Mou3clZ1QUKh3LR2y8QgICcFEgdrN7W+/NTjNz5POTXD8
	 tGPWvGFqdmYcnfnusVjAn1KEovXo9QjL7eagYIEmkvbg4l/uTcpU90gUPof5wIl2Q2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=;
	b=Yyx4I2jQb3Q/duP0Tzp+ueNG2gqHr0R4MQRWd4W05Wx/Yxko3nwe6GqEvsiPX62oef4M
	 mHDULqbDcEx2Fv+EZOcIUEplIzIylx9DLx/HCkZCXg2VQcBZr2ZnNF8XTaK+p+E0q+tiK
	 nXjhFL265DKLoSRm7nh+SgCbSIW9wlSqsBtlfzgNN+ezH4yj0GmNlL6Kn/w5xE6BqU1l/
	 GzCCclQVfCs84AqKmg3mi42SIJ8xN9QtiTIHElNvsTZTBJG3Db44WbmJd5UKvr6cx+nj3
	 psz/DQUgz/ApDbCvvqzibtrELOutZ+QsxYuwKSAp4nZ5xxRg9olQEqrwpwqVUfiDDww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ota6asvK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5rEuLWP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E1E606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 09:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E1E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ota6asvK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5rEuLWP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k2Y21201641
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 09:04:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=; b=ota6asvKHAG8HCoX
	lA0SK5IZcxuOv2Jk7I8/okbmZ4bzTD4GJTaeiHHqxum8vickFpGK/FeCeLtDenXF
	sab3aZWfF5gyaYjUivfwaa3BC0R8j+nUqrIzL0SFaFL+UtqstyaLuX0Ptvdzoa4i
	wQOsFUZqBAng1MAYl1fDkJJKUX9IehbQfIM9zymmNwrVaLrjWzScLyzr94o4ZHvd
	U+75Bi8HPqRroU7rb4vOPf5kDdeWwaAJniyRRT4kPlUEMTGJncYexOujuLwHviW7
	pwOIVW+wYZyWVwEfd0rpO95f8Pznv5qszN2MK+FPI4Zs+yabnAyxc5nNZIWumFdJ
	EItE3w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtbd5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 09:04:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f20addba1so2166598285a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 01:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288654; x=1796893454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=;
        b=W5rEuLWPJ0iWDPJIrWYeDR8OBgd52F9MfQ7NiJYoSON9D+RsErxd25h/jNVXwE1+R0
         HUCqIQiKrA2KInKqj718SXMI67i+aJMmkw73yI1nHCm2t8bKVwbdi3OQDLAMN76b3xE1
         7karPq21rFzd6vbVMSkuyZkYrFwWwwcDxR1lNYOnGGu5LbyuCpnf+HuLmT6iICImVZy+
         +eJuqi2beApeKeMAtYpJE4w7P2g+z16tIdSrveot3drdD640HTUc6IYk28I/Q/7L0pDn
         LQTlJD2JUCzriPiOpomM8/l438nCWWeWTvzLW5JTLTCOzNg5XIQOIVjJ+MibiT/1xhSb
         rNqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288654; x=1796893454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAhDGL6F2r7AyeSiAvKe6PBHBRAjxtyEdj4pRS/IDA0=;
        b=ijaYIauDi6ZYMQntXXXuFAbUKVa8q/WZjpikX4yqsKzBPdOHBJJWFaTn/ZgPTT4DVj
         ZzSkera8zYYjCCojX8SHw/jvkqoVUForWqGFT3zecYT843V6SIkWclbokke4Hob8Nb52
         SF1DbvmhDsQtqmhgukElw3g1xLBYu0bLbLwfKNWhY3Mz5OjpX5+b/gQlgLhnmQMowZGv
         vTizXGqVxd81Qg1x3666+E5M8Xlgg6OlaJ+wPGP9YuO26nRYIuL9YXfhY60YeHH6a13w
         A/mPieQt3Xz4Q2XUDrdY2yg7Tw0d1tXanNJxGM+6Ep4m7NZnpCqmoHvjXOyuIuhCgauL
         +4cg==
X-Gm-Message-State: APuU4Z/CEptwA0kH4Hw13WzWo6/TqDm2gBx+nA0FnmzWV2WdI1aXhiWa
	iXX3B0NsrZXRKWA6Y9r9N1xGfO5k9wqCDTjXcg1ghlKCMjC2c8ZpH39idFhN3YHA6qs/u6Pdq8p
	UjK1dKUqhLpfE+BtfZ6PdOBHw8fNXudBFoqnnr3Drh524PmT4pIK7y7gtHFwfGfZw0hXU
X-Gm-Gg: AZFdTZdFvIIJHgov5VWsGORr0KPjMWhoGv2Glfz+Dt0GeVefmK7g+yVmpptrIqqCAkl
	VsbBRL0Qz4UaveHt76emQxdftRn7oyVDrDLoaNu92QMeShQd63P9ysuQ6OZ2PRE/PsJxgq3Lvcs
	4ABWlfomcgykgpxShGD1mGlCpPIuJjEW+iP+qNJeDd0vfdBoYBjv/NzG2rAZ7sCP5WEwjAskK6/
	+XpfsuY4XnUSEF7hhMQryoTxp0DiqkcwQzOEDgQr2stzFjSLdy0Eb909fL+GvCOHJcOgcMUxg57
	DUaMTXhwB3idxBG5tyTuJSrcKw2rPsNd4jJNFJEMgrcA22f0QKmjKcUoVcYQ30LFyDQwD9401YA
	pXugsgK1gaaqgWpKPDpDYZUUu7fv0fqLPfBHZ3sWappKWJ0M88NofpXAxBANJUy8HA9u/3wGfuR
	oy5UPonyJnH9WzOgYAQgwfpqZa3IYn1lSoeVO1NasIHw==
X-Received: by 2002:a05:620a:1a28:b0:93f:1936:b20a with SMTP id af79cd13be357-949bab284f6mr7628067385a.76.1796288654241;
        Thu, 03 Dec 2026 01:04:14 -0800 (PST)
X-Received: by 2002:a05:620a:1a28:b0:93f:1936:b20a with SMTP id af79cd13be357-949bab284f6mr7628062885a.76.1796288653664;
        Thu, 03 Dec 2026 01:04:13 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.04.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:13 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:37 +0800
Subject: [PATCH v2 3/4] arm64: dts: qcom: sm8750: Add interconnects to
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
Message-Id: <20261203-camcc-fix-v2-3-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=957;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=BvDtpa8vkRfmoxGuGNXh628QKSxV+lqMlkLQEVgXEOY=;
 b=7q4G6bmCL1eXB+hUOY8/dzzF3d63WNgKN8dSsZnyhwS5s7wLEwY4rRzmn2ruW/zbP84dABTGY
 iRNS+EE+pMID8q5RNwl/K6ypnkvx75QR7RiezFSs2Mi5Fh63p37+elh
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: kQLekLX6fH24D0GSs06gyrnyHc0QLzzB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfX21ateBHJ9o8P
 wg7qbRz3MmBydk+7c/tCR+mv1AsVnLbEdl+zU+q12R5Q0jq2PzUuALaiN73Vd3VLB+SCeMcWNuc
 xyCPN/ikuAJauuQfbWcmXT5nqbvIH30=
X-Proofpoint-ORIG-GUID: kQLekLX6fH24D0GSs06gyrnyHc0QLzzB
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b11308e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=i3USAYRW1F8oA6yQWjEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNSBTYWx0ZWRfXw9WszBuAQJz6
 ssiAZZwustnzga1r0bz7bJV47Ys0z26eK53JsXhuZUtXY94nIQNzsBHC25Takaunm9ohBxmqARh
 kyKwv5yRfh3LENZPDRkpyTeVnChMC+98AEAFF8fcRxOxTDPeRA3AGh3FbZ4iV8Y2eglYgdkNkHC
 JV7Mh66SqtBaDrRbdMW+5j6W0g9S3IKHbgOfGdjRquYq5OCKhWwuw5jrEfx2EatmxRcZcG5P9lb
 QMVxlKBByeNJ7xdmJxLHT22R084/c2hoa+psIbS6pvdwGL/XcnOcxq7xlYnjqcTihMzJVBqBjGV
 MayARcW7ZOwZ2Ed9kUNLjoDQfLrZJcAS0W291o+ttkLK2S5wsFtPVTXHHoXf0a0XxRUy4fG1RiL
 zQI4ccK/v9TozjqLtXP51qQrjU+8hGpG3PzzWjtQIdHUJRPnpuVO3XVKv4BvVA7goR6f9pcKFee
 9dU+iBhmTwtuA577ypA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030035

Add the interconnect path for the camera clock controller, which is
needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index d8a853c31eeb15fb1d0023fb8b5a5a59a9ed763b..7d59d1a2d41e9beae01a4b9561d934b70aecdade 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3791,6 +3791,10 @@ camcc: clock-controller@ade0000 {
 				 <&bi_tcxo_div2>,
 				 <&bi_tcxo_ao_div2>,
 				 <&sleep_clk>;
+
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
+
 			power-domains = <&rpmhpd RPMHPD_MMCX>,
 					<&rpmhpd RPMHPD_MXC>;
 			required-opps = <&rpmhpd_opp_low_svs>,

-- 
2.34.1

