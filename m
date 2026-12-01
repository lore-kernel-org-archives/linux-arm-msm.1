Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145836;
	b=r3V0RZlWqBhUzc/1Ny8DIPugCv4mZBEEKPbhv9a+Ci/zxCrgAcFrigEM3CZ326t0VsW4
	 /OOB6T7sRSnLTlUKKhgopcgsSEz35oqaXdC+bashopbuvvv2W35v021N9n5yAaGh/yScf
	 pfYSriJmogfRYlEGr2JVMcLhos1YPEtKTzzRf5mAxqAlPsEAdG13N+OdshabtWsrC5JDx
	 ofGljr6P9/78cooQl6PN0I1NiK+j3tgfIiDSP9jecXBG1RAIf1rl/aYQRgBLl41POPrUp
	 F93p7CO3iT+476PRpU6vwVH+C2fFKYSP+QAqAiOLW08a74EIN4yPjXwUziS1gK0O6XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=;
	b=KUohYyCSu1CctCIx+ckk3bbgGHERY9y2e5WFi6X6Q4+XOXlTotYITCwO3yMh97OtX+nC
	 gnKDDnwlOSB5wF2sCyJWa6t8GbuE+5Yiu2rPBO1P8k2MRy1o0p0O+ap3NcV5imG5WtQf/
	 I+npFk8qTqeoXKD6X3o0jzimgG3xdDCQ3XLUdzgRW6Qto+OLcGANjcotReasZ5HtT/Mc1
	 hZ5sWv1sUFSoaz5mv3HwSvSYsfrvE34IYS6+O70gY9aNIXSGMZfe4e9zoJTVYLiFkMGM8
	 gKQMaPfy4usOphOZq28h1uuXBCAF3vqasbj+sa/uMLmrNPpBhzayCOEElSOaWqzyAhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VqUH7zXY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YggRpeKn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D19B606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D19B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VqUH7zXY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YggRpeKn
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7mZR087744
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 17:23:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=; b=VqUH7zXYoc9MBBvq
	O3RWA4gzw5gdrXEHMKU4gQ1efQYyLH5BsBM8uYrPTnZZwLvtoRqfRu2aShctlNu1
	/6SbtcE24ECpqrh9tEmGvcFCAyquO3r6lDMxeUDmY7TgkSXSOdmE74Ln7tJ7tiLi
	YW3/4x35HNHPOz4oX4QRTOhWNSrXMPBNNXs845/MvIXsGq56UPGwdYhrRMHiaNIv
	ZJAlaxsVTD3jIoBrmH+3DYT5tW9b0+LvGvm1ZJ0w5Sb0+qaX/Az5H5n/VrtRoiHF
	fsUKwXxmHUR2/f+tG1zsPN5p42b064VWXzTe4s5uTQy6Shu6gXdXYQYzKZ+nKefI
	O6oZAg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79nmg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 17:23:55 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11856503eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145834; x=1796750634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=;
        b=YggRpeKnauVH5TH21P7ae86dnUSozhrdrQHumodJC1H1h0PdhBlPTHDymD9lLaIIOW
         p1rJlt/v4cB2ROieI30xnKNus2LQ44M53s1G4cTgia4OW65rWrVwPwQ7CuJfV7ig/kbS
         WnlRKmMdFHF4BIPun2i2TvwcG0fwaFPh4sdSxSzrIzacaIXmylTce+F3V12B/Vwhj/NB
         IW+eGv2jh5zEhLJgpo4/ENYooI3fkUK0tqj3uQay/xx/yUP6OssWuNfKKQBdwlf3oUTQ
         +55gpLPyfar8saM3+NPTfpuy2A1LDR5ioiWNdcH8AU04SLmEbWN143jAsyUAm+lxKQku
         9rzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145834; x=1796750634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFzEoH9GXNoiT6dBqABqd3ICaEwKv5YULH5zjYQViBk=;
        b=UFlw0HUKxYiEEWBbEyYJxf4WUAXIekKn9v4C6Vv1SZbilHQi39y7aHmjZk2yvp5Ea1
         m2IpNDogrJP5hZQepMnvzL489fvdltj+3nvGEodJe4woqxs+xTdLHR6kotDCx3/dEEUa
         Cr3mhYdcV8oiyTHFW+Moc07SH4l6XgruZZHL1h5leOeQuxWrluJp3eZUc7zN6PsJjDRI
         8MR7HSZ/q1uj50dQyZN1Ye9YeMur8YwjH9rZ562cusZcjVva6CNm541NsoiVeNNARan0
         NWnUebLgWojSqs5hM4Ev+lu0GpPYopV4GdbnsLFv6FgJYhK7X+QMkhmGOYSO1cjD6enf
         kzQA==
X-Forwarded-Encrypted: i=1; AL+hErFMCJnFGu/10ZLNc37x1Y4NZxsejHyHi8WPTW4e7DQpaUDWXek+qmP7gO5TpJFPQk7pk6yDexVD5NTTIz/k@vger.kernel.org
X-Gm-Message-State: APuU4Z9F7Z4SBKCoZP+I3sVckWXDMaatfkl+HSZwbbGb8vn23pMz12Th
	lNWsGzCPj8YPbZJPhTX3GVyGto4lnkEpKEe/lr+FVyX/ilzVSf4PyRNod8vk2Da33p6VotrYN/2
	yHOEr1/ZGDGFnk5pKSScjqrYrNQSFg7JzT3rJKZZd+n6Eg7CaWF397wu7V9eXmwk357dZ
X-Gm-Gg: AZFdTZeXifOR6vIdQgvDiCqeIWZ785UsmqaEPCWyVj1SxDQ4TLpNkttqRiWSGallNWW
	cmcS9uQDprmdbR7vJVqJBRSv/90tOl1hubdB0hUpJdhjuqhMGtPUwiXqt+F9xbQ6qOzwFSKUU3D
	LybBkO9/LF8XD3nEH9vngoHAyp1qIgCEWdIg/+0EQGGMGLuf19V+j1CNRYv/2bqNqtmrTqgALVj
	J0pQ7s/CBBXHWM1YQ6asRDjNl65AXJpIBSDDh69qwPqIIhDZ4sFgUiZilutiOMeVA4uTKWUVnzJ
	oGB3G8hBNsQAW2sLzrXLMDLmiPUoGvHVc2sz6IjEe/fxqkHfJTMt9gSofS3R1biSTV+XfWPUnHa
	KwOv8lipq+3YDyfP1mKk0PpBNYy6keQVcck34KQZnfqefUaYPO0c1cTpijeTOri8a3iilmKxxNg
	==
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr36400040eec.11.1796145833987;
        Tue, 01 Dec 2026 09:23:53 -0800 (PST)
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3856f14b9edmr36400015eec.11.1796145833483;
        Tue, 01 Dec 2026 09:23:53 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:53 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:23 +0530
Subject: [PATCH 3/8] dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-3-28ff4074e09c@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX2i0apOcjEwjX
 XzKZNS3DnQoz5dczJmU2qSrokANNtNCG8qAiUxcZugmC955BHLKriSQxHOiMq8f0xesQ/bOyS1Y
 gV+qvmrusxyahABSF3iv1xMBZl8ISytk+Np1kaUXx0+QJ6sidcFYxTNhLGwcHcmjzAxZtJOLXO/
 AmLUkZLcE8phjseTFdc1hlkvve7woP46qiPmSUxLVG0NSPBzpsxi0lkI5CgvsArmaHG1qe98Awx
 3FT97cGloe0dUuvG86lbjnYv75KOrBfpjWSwD1u/GVNL1AR7G9CR0U3TilU1t+BvEjFEZOupObt
 5QG+Q1R2OTWXQbxWGbZ9HOxbNxx7/X6dXPfeOTgw1F3+aa0T+iAWhkmw2Vl14SvqnlMEjDSa3Wr
 +pa0NBV9BCkiHmJAdeVIP52R8wxBAya53IX7/qA48FuZkyZyudt+LqNUCjPtj+Qi1uo+TNCMN6g
 bhy6ccxLsqQKlBZu39w==
X-Proofpoint-ORIG-GUID: PXi1O_OGv1pFlWadTg6lQzjaw5kC1sM3
X-Proofpoint-GUID: PXi1O_OGv1pFlWadTg6lQzjaw5kC1sM3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX69eXFdsoSaSJ
 +xP8ZkRyVqDm+jmNAlmMGejP7RV2/AJ66Vrs09Mw8t3HENXi0RFmouHO9TzKRuZJBvqvinuixpp
 LUc+ns/zw7Eds/KtXbGYDwYp5Plu/H4=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f02ab cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pFW6rixb015vM6Qlmr8A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function to the list of valid TLMM functions so
the GP M/N clock output can be described in device tree on the Qualcomm
Hawi SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml
index 2b1354e212e5b0f72b756129372654c309a3f947..2afe4e30b68ae730dbafa22a59bdc5c9a92044ec 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,hawi-tlmm.yaml
@@ -70,7 +70,7 @@ $defs:
                 audio_ref_clk, cam_mclk, cci_async_in, cci_i2c0, cci_i2c1,
                 cci_i2c2, cci_i2c3, cci_i2c4, cci_i2c5, cci_timer, coex_espmi,
                 coex_uart1_rx, coex_uart1_tx, dbg_out_clk, ddr_bist, ddr_pxi,
-                dp_hot, egpio, gcc_gp, gnss_adc, host_rst, i2chub0_se0,
+                dp_hot, egpio, gcc_gp, gnss_adc, gp_mn, host_rst, i2chub0_se0,
                 i2chub0_se1, i2chub0_se2, i2chub0_se3, i2chub0_se4, i2s0, i2s1,
                 ibi_i3c, jitter_bist, mdp_esync0, mdp_esync1, mdp_esync2,
                 mdp_vsync, mdp_vsync_e, mdp_vsync_p, mdp_vsync0_out,

-- 
2.34.1

