Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591112;
	b=tKuT3pe2W//DlVEdiZ547o+qQMTYryvUjUtWyLwH8hLGoyIfPfp5348FVQDSY3ViDFxh
	 TPW84wyE7nr/jr6zrm/oJjferpvUo/1H+lqFltdK7sMGoitgR8dvVKimu6qTnwMY2Ije0
	 yA6/rdBCU7gPS4ozkLLT7UhX5xrNJX9IaGhco9TwsTm9WdDK5P5WyvfqzARPwx7e4HxWD
	 HGJPAYwc2nOiWp9Emdf5wPqFr1GosTMKWaSB6Vn6SCb1T0np7KiA6Lqq/zL69r5WZ2V9M
	 bvBxOmYT1y8OIuJfoQaOZRTPMWLovKjEcv/4rBRyBLe3gN5XtAa0Dr7+e37DLPE5Rfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591112;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=;
	b=a29bOazdbTN2LZ7wKRIwjxFtuWtWY72LsLBwrldlQ6gBM9pP2LMAZfsFDQ0EYpKkbYI7
	 7TL8DbYBMN0SEuA/4AfQSDWy4t7VxqJXFI+9YUSNC0yNygp7HSXoa7d43755PYp5R9kk8
	 DZmi8nJFuW0Mpwv26i0zGFve8lT/T3nnPIIgBjRigqcPlXQuFKpC0TLJ10szVpqiWX/Tw
	 9BqzwNcmiTozvQEZN8HqslAPRw3isR/H24GUTsOpIGScpyOWDzOK98A4G1WNhAbuMnZcS
	 QqO9kze6qLwIpzzp3IwlF96M1OcVLczoq7ILTbQaHJsUZT7IjzKKOdWtZkBwQtFCXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l9nJp52U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBKCWPlw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B678A606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B678A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l9nJp52U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBKCWPlw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pppx4064042
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=; b=l9nJp52Ugvk1qf9E
	fvymQ1dZA60uwbWppqyQcD9LguZ8nJwI9xvdFD7g0DhpNE6oXDEW4viNGUx+PAnJ
	KXjaDSuHrWAVlC3f0wSp+FdBthhDai4kQz23jL+VlNYaILSJ58pp0zghD6eBjdPE
	qCPBHqv/D/xZwL+DtexfWaddPJppUONIfzZ3k2G+oHUT0R0pAuGiNirwesgVxDjT
	pCCf79Yaz3PwEUVB+B6nrzN8JHz29SmvYJQ8rPGjCG5EvAd8TQaIS/0JrjIoahj8
	VR137xoSSIM/YgkEpnUUaTVA/OYsBDIhYVDRxbYV1CO83jUzrgt8tDSQqB7ioefi
	WlNbJw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9hx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:51:50 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2304e2653so633669b3a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591110; x=1798195910; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=;
        b=QBKCWPlwYHCDObs1M5k6+8MjtAuzzUHT/w/djJdC9g3S2mcnVj5F1RlQc2jKE3NuX+
         aMbH7Pfpx1ZIc8GW9n2F31jGNHEWlXwr6qKgNUTDfTIPgfeyc6O71KelGbrMP207LuTd
         MVXzDb/Ul8vWi0JCejb7LxdjqocTIcibSY21VoFmoYldUgVTLb4Q6CBm7CrW+gzltpuF
         JBki4Fdb2YcIC/7mdnhQccgOa0aledHq8H55pK6Qr1SJrdmzJ3CCygA6de+lwfajiyHa
         pgUxLslJu/eJDzl+Y49ePYbZuvTIgpxR3vStL3d4zEqNDRgorRadUAG0x9R2cf/vaUYM
         /5TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591110; x=1798195910;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3P4Vh3Hw5tknqsv883t5MdIZA0XSMFMeS2pbny/xvj8=;
        b=KaOw0Xd9xqGu7hAXZyA9sxkV48/aiEUl/M6+am5l0tDWgHSDHjhrEdkH5NSbcr//NG
         BOGoTHEbS30ejS9HCsPSQrZXg5m7+Nui6Z11oO/b/HhuaLKQEcn0dX8SR997Mws192+k
         4oPPP661PA/mBibAi3tPfxG4vbS7HgwHnh1Ftv00UNlNRnRQvYr2dgF5x2kY1hJzDPB9
         /Z2/MvuXutz+HiNqTJnw7huiXcQTodY64bDkl8kHFcO6xl/Yo6PshJkzluPnLstHq38e
         JklEehngK9w+cWu9kKP1RmYR1PtSK5EHVEM+trJEkNw/zKuYpE5SBdvXalSzv3+erygA
         9Npw==
X-Forwarded-Encrypted: i=1; AL+hErFlfIPXH5AndUAIPHArVsl+od+KeqO8aQdOLDvKzRGQzoqfkud7MvES/zJfQYBiIWhGBQPDtkqHuao4ByeE@vger.kernel.org
X-Gm-Message-State: AB4q+uF3fn33hgE81RpN8NpGVcIpqrguQJnq2iKJOKWBijkONlpSLlRW
	zun2LMApL9gVWgI6cAAMagzE2KYUYXR6VKc0VtSIBtgSxskxQS+P1+hSDlM/+oQP/B+tn813nyb
	p47hIGJwESgweYtbU06eIrBH/h8YiLYemZ/32D6LaGGEAZ8NVFZ08nU84gQaLq1MkCdHx
X-Gm-Gg: AZFdTZdiE3DNpN48Dqsl0MvFmh4/i4X0LBB7aDPhfYHNklMPGMXu3WiSiwOvLKl9W/h
	kcc3e6Gw5eenNlQ3wEaxk9A/NA+VinXMqPot13ynYxVJ7l2xuotNj3TqPaAeNqPbjxgzXc6fADY
	Awyc1ZUSv3+0wwgf47tJsPX4YNWWFL/x8uXZvnrKzOHMUAF6jEwcrdiynYZbTVpf8yNQYynyHP3
	1+nh0oR06NbXB64kERyKXp5Itb61wyoiD+vCcCJXmwcUQWpCI8+iudXF8lwcIm4YxoPf9WxJURw
	vcKDkZjbwqvv43W3M0O8IdQphgUuSA/VkyT1Mt2U7X64ineqszQOVeOqDgEKSzyKl6jd/EzthWq
	R1YGReuJsAtAqTCU6tQGpj6S4brJAjU37z8CJF1VF/rs3r8a7eitU0m0N9P0e9exdqA0XWOd0F0
	LfSHusMQaiyU6Fpb0=
X-Received: by 2002:a05:6a00:4307:b0:8f0:55a6:3916 with SMTP id d2e1a72fcca58-8f211325513mr3936594b3a.22.1797591110346;
        Fri, 18 Dec 2026 02:51:50 -0800 (PST)
X-Received: by 2002:a05:6a00:4307:b0:8f0:55a6:3916 with SMTP id d2e1a72fcca58-8f211325513mr3936568b3a.22.1797591109840;
        Fri, 18 Dec 2026 02:51:49 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:49 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:15 +0530
Subject: [PATCH 3/8] clk: qcom: camcc-sm8650: Add MMNoC voting for camera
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-3-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX/EKNsbdCuPEJ
 LMWEggQH3QcI/pj8REggi3UPZn+vSc7uMJ8S5JjzA93su7ZSyxKNolVZEKD6p5raXQ35X48KfyI
 LZutvQQev2I+pAMYGmnUNKr9iTyodI8=
X-Proofpoint-GUID: xb6yFGxfHvSiXtislSJ4ffUPMPvBGfyF
X-Proofpoint-ORIG-GUID: xb6yFGxfHvSiXtislSJ4ffUPMPvBGfyF
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251046 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX6bTfoMC4WcTv
 pX/exZ++Tm/u3+B+ng3YQ7bXYwkiEi8sApyWy7wEIXlR0VXAygOf4Mj1KYZ1fmtmESUYWwhbndv
 03IXnzj+MAGDt7xizHUXrHtjIZbENSLCaWbIFWmoEF2FmKSkikQFHUl+moyG5wO558oZhH9y4VA
 qEBav001CU67I8CTV/dvIs+jgflXjygbavqGhBed6xoO9dRBeBUaxw2nV5i2LNd0QNEslFGAgdk
 E2gsLkjro+Q0LNz5byUv7NyZRbiYdeaU/ZpJpF4pt4r/Cwv4uKvo4G7llnO+QruKe1c/gYpvHTx
 X55Ofa5glocBUER+nVlh+SCLpg89sT3uO4Rg5czS8BOg3QhzjVYoLGwWQb8foYmptKXI2RLUzV8
 K5eTLYQSRLstv+oxkX1oa7QR6jWLVi2K//KYengT7Gh9belUqtS8gziTQ2RaAKzAkckf9y2KxcC
 irvR22BkMdGtEgsz9Yw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
Fix this by explicitly voting for MMNoC bandwidth while the camera titan
top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-sm8650.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-sm8650.c b/drivers/clk/qcom/camcc-sm8650.c
index 3aad816ed23390a64aa84057eb96fd1802e63e66..978074af74d9e33dcc27335a24ff5cb5a61649cc 100644
--- a/drivers/clk/qcom/camcc-sm8650.c
+++ b/drivers/clk/qcom/camcc-sm8650.c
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
@@ -3214,6 +3218,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_bps_gdsc = {

-- 
2.56.1

