Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591098;
	b=eWaN1WpvyyLLJCe0tA9LInprJKDoJ0ptFci0oh/R1rmpU2vr7/ZhmmWkVLAUri44+tAH
	 Fu6n3vr37+GDkKsbZ4Rco+45ZtOANxwBRH4PDfzMH2wkWb3JskA71BvTDVfhIMM1/Anuo
	 z/L5IBkb92kzcGe/oBuWyYk6/xlBzM4hu8bzhRtwVdnHXsLqTv+2SKDpyyWWxIwXOjzuT
	 WCt0wsR9Rz5nENDGqA5hcVJPVt5L6+04EhkOHJcv3yqg/aPJNGv7SHaT36brFweWX6Mo8
	 LV71oR4zebjeaNmnWZkc9vafTv1o5afH4KkbpZPcPIXXrg+FdfE16lxzS999kiNWxGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sh+j0yyBwGiHRvvuB+NnaWgThz3JWmTIAJCoSFkB+Yk=;
	b=046G7DAJhnXNbXD+TOvysz8jYPEMQ7LveZ7K5+AqQ68x5+Gr6nrJ7kze3Phj0pG/P7Ic
	 Wb80+pf2XS1JKsQYfAmcxufmAG7IJKzS4sXs0LkmyNyJQ5SXUtEn8wwkq7wDQHLyzqrAK
	 eLzVrmDa0zMhSTyIbOVnhD2YtdDM/RuWSjNAZsf6LK4I0wefDHr1gKvg/z9IT7aOQYZ+Q
	 SlOX5LKvKq3orUwawCDFSOxcpZRKnUml8bA7/pmR1+82xgbr/+f62fia3LKWnyDl3SIUY
	 H7dQ+Q0c9ivYfvtzQ29/36DASgQVW+5AWAh/nqQfZgjgqlnYDQeHTAJANAZEMwjUmIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9HQJWRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YDE/xYPV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52BC606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C52BC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9HQJWRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDE/xYPV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4mBN3006437
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=sh+j0yyBwGiHRvvuB+NnaW
	gThz3JWmTIAJCoSFkB+Yk=; b=K9HQJWRjIvT3wtaOOsH73AqwCbig6mPrh7sLVw
	7iGyiF8AUm+yHkVyQR8HkW80NdpdvNQSibvd2mZTpMh+limxk4Qo9cH5wvIzbvqU
	p71ZzPS/iIAnXVx2eypDEq23kRHRaO2FbfvIp7+AOSc8yXb12qhOBS11zNIESMxa
	e7piBLCExBjBOMl0RW+3NYjeZYsG51rf8TjfHpJ3lhn5ervCliOKtBAg340fKz99
	QZBsyjL1M+TqIWzqRRddbKrd1IiDVMPpYs9IhoHGcN429jy72f4HFLecrIHnX8Wz
	CdfEkArtDkHL9cukqfkBXHleWPsi+ot6w8te725iuPIB7DXA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg5ms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1325394b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591096; x=1798195896; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sh+j0yyBwGiHRvvuB+NnaWgThz3JWmTIAJCoSFkB+Yk=;
        b=YDE/xYPV0PCHEWYbY3mHK/j1o5gJsyonw+dmr83vaIFyFBJPfBQd0YV6QEimaXLmiY
         c7PxxwvO2/7t2pMMBSAaBxo9zFPJ94rR7rvzhQ2pVcPz/AJTBTnDxtNgEL5WKxIfmKv2
         IVkwIm2oBhAg894twVxcnK8nbWwFppx6to3eotcoLjXyUlY2WajNhRC3OnvJbay3zVqs
         RzmIIq8kYZAxPYFv49jm0g+zSG3dp1wCG5R/7oUfgai+mN6K91phjb9hkQqJ9uREoLOB
         Dao/q2+cFVb8w4LztY4iXfJZ1lR1bocmFIzQf8/1qz6h+sfrOgNLKIGMhgjLZzGF5bmd
         QylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591096; x=1798195896;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sh+j0yyBwGiHRvvuB+NnaWgThz3JWmTIAJCoSFkB+Yk=;
        b=pZLtWLAObjO9vnr6DPJ4JnW0xBkGpT5q5kv6KBwWUom8HjgNhN9oXyBureujNv6GKB
         qCk9XKGKJj2KkeIdw+vRetY8/QFUIcZfGx3McesOgs5jvL5RqqlBNa2MqZsW6jVI81Hu
         6chk+QPUq/792KiwXi/JQ67X6fUV6Gh2h0XGRVl5JUpF4xTATozlnCXJ07vB/NGqTzI1
         3qFg08KQBElytGaX6Z9x4RZgGXxn8740mXRiBXIvv3tgUcrql61gE9ULyBwgGRWvBBj3
         IAm7saDCCK2rvnzYtrNwbFE7/W5SES/58FWY+j5R5QkoBR+KXk0dmXsB9nEEnJHD3p78
         Rf6w==
X-Forwarded-Encrypted: i=1; AL+hErFpQA68nV5d3nvu3yi61YzEfXzqz2W45K32O9oiY6AHJIloWZsrLt+STKvgln4OIirobOpFzTBtRfn9FSMi@vger.kernel.org
X-Gm-Message-State: AB4q+uHioDQIzCRW0N6Wk0cOFtkZowKM4KCfE6c4zlknV54dVjPnkf8w
	BVjMzAFTDEF/vCNbohVkhG4B46daa255WiuUzB/jAHujaysY1kn31IxuaZ2DQ2HQD31mFc0g1UJ
	KP6n/R+sxty1J0sNHX2H7MrKcrLunEajK43i9NREFSGc1XPZeCJan7kkNpmy36dZtTxxu
X-Gm-Gg: AZFdTZeH4qzzRMd20hlZbmpuySVjs/jBhwgRxwYWiTCb8Fd5k9VQDrRJkWWwqR++4HX
	XO2P5uvBNX9Sx8N9oMmVlaceUsFoQt/5iXGambb/TNiCzzWd7TYZ43CDqrps3W262Vd15bGamQF
	qFOhwyfTIWTDraqxPqTAdLogoSZCFyeURO2USKbf10BZAbN5yoe/O9dNcbLx2eSj1slYNXGXr+j
	Hnu2ke2dtYRm5f+D7x65SCdJUoiT4e5ZWTFMj6Xk395WVwPKg7liW553nzwV5iPDjfzyDv5aZcC
	YWtmG3ASB39m749YpYfpq1qrdYx9n/MvIOrf7BWWSbuFeBX2gWw8mlsfoIyqMhIokF9BPU+0R/G
	8KUbP96toxmT9hhKFD5XWGE1MgilGY0/MncCOZclbCOrYouHz3ClKSt1EAvyl006ZqzkxkaRjKk
	c3tDBSJnskLIvOjX0=
X-Received: by 2002:aa7:88c2:0:b0:8e1:9dec:a1cb with SMTP id d2e1a72fcca58-8f210636f08mr4048791b3a.39.1797591095613;
        Fri, 18 Dec 2026 02:51:35 -0800 (PST)
X-Received: by 2002:aa7:88c2:0:b0:8e1:9dec:a1cb with SMTP id d2e1a72fcca58-8f210636f08mr4048757b3a.39.1797591094684;
        Fri, 18 Dec 2026 02:51:34 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:34 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: [PATCH 0/8] clk: qcom: camcc: Add MMNoC voting for camera titan
 top GDSC
Date: Fri, 18 Dec 2026 16:21:12 +0530
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACAQJWsC/x2NMQrDMAwAvxI0V1CrEEy/UjqoiuJqsBxsEwohf
 4/peMPdHdC0mjZ4TgdU3a1Z8QHhNoF82ZOiLYOB7jQHChGFswh26+zYy4ZpaYI5exHcSzdP+GH
 iyEOI9IDR2aqu9vs/Xu/zvACuWUOVcwAAAA==
X-Change-ID: 20261218-camcc-titan-top-gdsc-mmnoc-voting-ba2a8a202823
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
X-Proofpoint-GUID: pmoPrlSsi732X9yHr9sNmgVqkLDoA3VA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX/HKPnE/aGD7U
 /CDIJvtBFFZL4QYaAgcAXvo1HuKRhMY9CyxISVJvNyaLq1KvpWuHvja36273VJeHZfi7JeZpBo4
 F9gLVLZsT5Xgqg9DCmZ+q21bNEpbavix4mkWBO2z7s8lgBOf8W35VTbD+LBrandBCdQ3f0PKgxp
 bynai9BK6NPmxIeruJTiIq4GpLMI7k0xCHNrZBKUpGr2a010Km/qOGI6UdN3+CfQ0+uCMMkpRam
 1Yk6ZSzt3vKF9qv9dEY9Okt/zmtM4KGVDOscsAaiZ7yoBo+Nhz9zNmFtldVzqjQRcIMJL/WFulg
 zuWZyQJUaUsto+bpXX2EBC3EsggTurdAa31YsP8gjJLMcyZwVDtBc7YHjOS25rMTiguwBIC+We3
 idM8+FEsk3g083G6e1NnNZNN38JL/J4t5Bm+D+zGiXe2uPjnlm6dHmKIkcCfF1/mZvNpfvUeYO5
 OYfszz/nTGO/Xfh3gwQ==
X-Proofpoint-ORIG-GUID: pmoPrlSsi732X9yHr9sNmgVqkLDoA3VA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX/5QPR9Wkq2Q4
 wiHZUOOcg6WfLzFVM95vMGmmm6EtRCjI93gocX0nGsLchR4oVNzQt8mhXGPmrlNJm2eDsWEx7Bs
 mg9RbSRr+GEC7XeV/yw625jT/2RYrws=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b251038 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to
fail. Fix this by explicitly voting for MMNoC bandwidth while the
camera titan top GDSC is enabled on Qualcomm Kaanapali, SM8550, SM8650 
and nord platforms.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
Jagadeesh Kona (8):
      clk: qcom: camcc-kaanapali: Add MMNoC voting for camera titan top GDSC
      clk: qcom: camcc-sm8550: Add MMNoC voting for camera titan top GDSC
      clk: qcom: camcc-sm8650: Add MMNoC voting for camera titan top GDSC
      clk: qcom: camcc-nord: Add MMNoC voting for camera titan top GDSC
      arm64: dts: qcom: kaanapali: Add MMNoC interconnects to camcc
      arm64: dts: qcom: sm8550: Add MMNoC interconnects to camcc
      arm64: dts: qcom: sm8650: Add MMNoC interconnects to camcc
      arm64: dts: qcom: nord: Add MMNoC interconnects to camcc

 arch/arm64/boot/dts/qcom/kaanapali.dtsi     | 3 +++
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 2 ++
 arch/arm64/boot/dts/qcom/sm8550.dtsi        | 2 ++
 arch/arm64/boot/dts/qcom/sm8650.dtsi        | 2 ++
 drivers/clk/qcom/camcc-kaanapali.c          | 6 ++++++
 drivers/clk/qcom/camcc-nord.c               | 6 ++++++
 drivers/clk/qcom/camcc-sm8550.c             | 6 ++++++
 drivers/clk/qcom/camcc-sm8650.c             | 6 ++++++
 8 files changed, 33 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-camcc-titan-top-gdsc-mmnoc-voting-ba2a8a202823

Best regards,
-- 
Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

