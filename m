Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591136;
	b=WuGM+DIN4YmvqCLmW1nhKCEeztJ/SXT1dkfKSSBTfd0gKvyAcwwKMQAHcBHOjKyDfNNn
	 Lmb01e3M4J3gDVPMCg2pzo8mJFVmEjsykEOYm6EI6jsFVG14ImzNO44Xq9e5yr14SGMP6
	 UgLlqg8sjsdKbDLwhm16rEaXftIzCitBT1TJ0qdjeuilZsM/5OQIehmGgx0laYMZ2hFA1
	 sHoePDHoU0xMgvipwSg7Gl6ULyYAalBQjCD4Me4ZuMIiL1BoD/7gF+0J4BA35z9iuMZXn
	 D4/zbN3/k1TBOvfPiTeZoHWhEkmt9fG6zv/UPT74vS/dmMeR3PNc/0+BCEeePWt3b5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=;
	b=MgM/aDuOJUMY7yej92Q/1+zFxfahlRp/wKq2Oxk1URwLpdnJSxzTznSQVumQ8yXZU9MY
	 OEWvS9AeAPvpnmVjOJgWSaalDgkYpyh5OQVyy9mWQQLLNTRP89Ur3Ncuh38pVgPOAhfkB
	 ty6xKM8rbC07dfxpGZzuonHWDFKpbpIsFz1D+FlQt9NKkfqzNu4uduOVVMKoOgUmtVflH
	 9dmJEzgufnOZOqH/ODYs3KZSwm8PV83FHuoqrJ79R6wIGbVuG3QWVrmQgDXuX9Ns6rX25
	 J86rr81wbXzrORBDnO2nuIDW8Ndgz2d2XaYKWj4gJHciewXGHq0S6wAQPfZFW0ZpG6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IPuSQ+8P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPs2McoH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F3760A260B
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F3760A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IPuSQ+8P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPs2McoH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBvv1471674
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=; b=IPuSQ+8PAwzEaQvh
	4x2ugQXIgkZQMRQJGHD/CZTdhVkbDPNHlzid0riK6e4t/Ens5Cc1F1780wqcxGxK
	2HHhDl1bIegq5vEB/zZWXPCHzz8k9B1wv7MakyrtvDOqfPd8oAuwVz/Y512XSvrv
	S5mNWEEXNfhWyFCg3MztQ0QPnvjR7OMVBs/3JGWErFVfAA1FfcD+X1DRRkfgH0NW
	lxZG2jeBR4BUafctfaIh2VdZk8VkQmdaV+enh8yiYukelwSlaWyVRPvDyIvggaDu
	jqm7442bWgwIda5Fqy9CxH9VTzfw2lD0c8eFJ3b1mCB/SLTXyfCS8ULOQeAWG2yW
	BOTgpw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59wp0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:15 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so401940b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591135; x=1798195935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=;
        b=HPs2McoHMql6lnS+ehzynTt/o1v9bfiaRUke/dnDUY64GJwjOF6/Hb0PDrDfKWcGjE
         BnF82A/5caOtkseiwDdn8jLKpNzpLfopNB7np7VBOn+KWSIimKdzQmU7Z3fDeT9F1I/k
         JVjGP2VuIHBUy0qaaeFkSlp409MUctexnMVcOel4yc6eFUAPejekieEpQXoiu1HiRMLM
         4sXYCM/OmD1xblv57YB9KjkC4+d/n0MHeO89zSwKTzZCZxRU/FRJkU1N9clZSVvm41hs
         eWJ/KGcbZMuqTFLGVxXSCKcCY9tZAOUOKqHMewNI8Avi4VPSHT86WGIaMSNq5FWpvqxs
         Cu2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591135; x=1798195935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zSzjkxZdRzg6rNvNBlMpYPW4Z1V1ktwrELuiobkPKBc=;
        b=Q/hW1y7ilMxthfp/dthwzSFuy47VQTgyfx2waBWdLceZHsfGnwT65EwmzYXn5MHLu9
         Zdlw9JvBUs8gwPn3t8CEQbBnVx7/kS7B8S/1LebQ2+dtHjZoZUcHMD8D5dWqutdrx04I
         oAzOUBaKjIywK+M+BvSrT2upi2FL9ZP8oUVfc2GOC+xk03LXD9xgGqxd47R13Szc/TgU
         L/xtOYmnB34jBxxGE5riaL4SaRmsQS0Y3avHtFc4RS1kM3pjDPEIk6bAQgFGYg0sl6Bs
         3FXaU6vQgFyQgedKzWUsBzSc9DHOVEp97DR52HQ4LX9TnAKl71ZBdAcsijPsqFv9Kze7
         2vgg==
X-Forwarded-Encrypted: i=1; AL+hErFosOtOCVmaYJOE4n5j7QUGmjITWfp0oAEK+fH/u7NgrTuynkrjydFN4QdU7Vfwwe60x8HYOpmtOPZer+MP@vger.kernel.org
X-Gm-Message-State: AB4q+uFXeE97fKggrsa0I1TJJLdnHh4Vpt1dpMlbijlfw7RLWqR36kcr
	/fN4ntOSQN3m/auo7pdvgNj3bNUBJPh+JhjAsk+E0c7HpQT2mfptkBdSvOD1qUam/vQ0mYXxIoK
	de9uYw+aMZRoCz1TKWrXEx+m/JufhB7D1ICydHCmnY8o7yK3qsQT5ufrJ8Z1x6+XAoT5Y
X-Gm-Gg: AZFdTZeavboQggnuNqGDPvDbpZQyBYDEzQIFc6I0AbDoRR9RyuSdcr8FTsAyjwz1WKU
	KwjIZMRDijwhJ235EwoMoVIKpr+Q9S0Icrp0hjrrywhdNA7D70Lv8wJPPyUPeMk7a5bYVpYXExA
	QKG4YRAyZ3pftPxhCGRvNZ0EX+oTo13eDsWIqke8yLNvUbZOX3WH2xaJ4JSY1+GQDTYsbCbBiiy
	W1hxTKHjZHp5OxR9UNpuiK0Dty7QnAmPtL09W4HFoelzwZmx5Myas3k2sauGoFkMKDSh93XHI+A
	o6LyGdB5sVPEBODqnq8Pn9OaKLKT6cvfLtoUAV78wYi5AivH8goPNYdoaH5Khknu4puN+L2sNWc
	YuGjDwtZZGDcS1zPruOnxegMLB6kSjWomJ6uELxH+Lg8hY5NfavjX2Zh6sehebSOBC85I0WWRpN
	P+oiBlxPWQWi8m6Hw=
X-Received: by 2002:a05:6a00:844:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8f21161a3d5mr4122850b3a.22.1797591135304;
        Fri, 18 Dec 2026 02:52:15 -0800 (PST)
X-Received: by 2002:a05:6a00:844:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8f21161a3d5mr4122832b3a.22.1797591134870;
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:20 +0530
Subject: [PATCH 8/8] arm64: dts: qcom: nord: Add MMNoC interconnects to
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-8-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX+k+XKIImKVKS
 nGegoRFDkVLYWP/LnKFB6aQGJBXavXABdkvrWTpqo07xnn1GYjeU1opOpwEKxxY7UXvwY3FwX7k
 2Od2S5dIg2Q8p0vZMembWfKX99Byr+duBBRL5l5QyZpAx/V4+/+rkzUKqAjdeR1vfcOWSo5cPqu
 KZAVs0uif+oHnqabG7ooWIkD3hy58sNgfA2bY3BZCFYcT8IcPgP5cksfGs4ETsyMl/YG+lrcVPo
 aCpjwQj34Zt+Wgw6AEU8/9OCiuMla6IFyG3QS3YRAeW2Weo91AENvDtzQSbKrMVc7LAnc0UPr/l
 K96eeyZBPEaUSNn5zFesOCuRSmA0altDn9i0fkfj2Wd9G3Da1aWUfC87Wyw1YRNZabroxoCTTuy
 4onhKYSZr7GkD1KwwREgcv98i4Bo8gcpVNE1Y0qrpcB3Yle3RO2ln4XMXHnr57AVxSCqBKW/rDk
 n9p4lM0ub3v3tCLfqvA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXxN4W9YkbyJDL
 OKX54v7iyJjaQTt6sfRdeP56F0kz8hfc/XjAD/kJKrmOTjNKswAsafd/r14s8K1DiPy3RPDd0BK
 TOw8S9v9kl54Sp30x6d9kaw1siKdHdQ=
X-Proofpoint-ORIG-GUID: uex8UJCUsN5spBfwSJ3Ex0xEFY14_kvp
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b25105f cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=uYONNsk3pBmi3jaZ6BQA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: uex8UJCUsN5spBfwSJ3Ex0xEFY14_kvp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

Add MMNoC interconnects to the camcc node to vote for MMNoC bandwidth
while the camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index bedbdac1dbde670a6aac2e5dc3af2127f9dfcff8..cd0c92f7007dd8c3ea35a33ad1add52472996957 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -1796,6 +1796,8 @@ camcc: clock-controller@9ce0000 {
 				<&rpmhpd RPMHPD_MXC>;
 		required-opps = <&rpmhpd_opp_low_svs>,
 				<&rpmhpd_opp_low_svs>;
+		interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
 		clocks = <&nwgcc NW_GCC_CAMERA_AHB_CLK>,
 			 <&bi_tcxo_div2>,
 			 <&bi_tcxo_ao_div2>,

-- 
2.56.1

