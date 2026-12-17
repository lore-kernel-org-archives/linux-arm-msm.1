Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479830;
	b=ZlHC3FvnGELSYVVlf6MPWt4YP88bQF6U3jtLC7e/yVdCpWiAHp+gWFxnzQ2rTkDK16AY
	 fc9ouGd2+Mxg2H1Jgacn1muQyCFhz/Q4buQeMLbWY8WC0j4x3fy8yzb96vvdBSVFbnuXY
	 mMCpJYihhxR4CpRvpaIXH0mpVe9DmxqOkjk+12OmDdPZZ/uAOAK3oJFkQTGt0yfaX22oA
	 admmlz9qxFaero+jXhnl0bjDdYNt/RE9liCkwzKYjYN2iIatQJRyBSdkqCJb9630+0MK/
	 NMtm0gqGFRhYNgPwJmcZqi3mbVWfG5AzZwLChBvN0pFRBq5CVyu4JGFLRge6BtB1wZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
	b=kFFvBBgeG9b0TmXaHJm1xFpqOm8troYgY/o3k/h7JYhVs+g3zkmfapxEOtsJWUZtB3Aj
	 jPEu7+OC975fsS46fMOvtyZFUcgF73PZV3kAsxBoi+uh4o6/i0PnCCGUzUtCi1nIy5uuG
	 IEUTTrrBxDAde48SPwS5bwLwHsyHn3bcOsaTBkK7hkqjy4FspE+fUeSivC2y8jBqB3obx
	 Yg+b6AZPHYofzsnHxhfy27p8ueCYAFtqaqtaCFgMueWNet7nEHrk36rlR4HWYK/STRFPI
	 JGdbBpSsDB+rtM9N+oPF/FSzU7oO0MnBGlNGtrMaPfzq7KZNeDmJXLwTprREM/Gq+ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgFd55dd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1YI7Ktw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5351606A324
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5351606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgFd55dd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1YI7Ktw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bI064158270
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:57:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=; b=kgFd55dd+DdW1KXT
	emxRzW7ACp5yATUls05R7oqsPoNpraMUv3FocuW+6yt4eC5J8QSLfzrapPZGk1VV
	kLzG8CI2lcNLxHYS4dpjPKtmrr0H+6rRkj1CXcPkSeGTg5BKnvMh6/ZSulTeGbzm
	zUZ7zM/zL2XE/JPoJrlPQCV4uYmc1T/JOxNAP5PibpSQxXcRj6cs/yetq/qjswDm
	cxB4uPT2k+A6kQytrHSyeTaZCVfv/l7oSHNNNHH8702L08UkmS8SpfTOyy8tAs5i
	uLUHz/yBTNgbT9zbGdoNN+LAc0EQfMW/ORAho53NRfZoIi1E6Tk2ts5zCl6/vmzO
	tibVOg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1q7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:57:08 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e052d513b9so244447b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479828; x=1798084628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
        b=N1YI7KtwJxjZWlhnCfSNrWDD0I9VRRsV7WyklSV/8JodCbDFyoLYzE7755uGT7moMu
         gjE5dKrUO3FZFQUB4l5UpuRQwHmDT/uuhsHqpC6iMhoBLtji9D/vdNpZua2QYoxmFjWC
         G6vNMY/uTBIKHuOSi+f5mlSs/RJF6Tn/71cvvT2nNhEI+iIlKUo+E2fS85fq8UFFMCZy
         GJtt1ERneSglbDpt33YWduntIW1c1nrA8TznLQGmtxtmoviUdhVididHvP0b5CvAjn1Z
         ELwqFUIXepLxSYp+ck21uDB/96ABJ76xpBLsYJQalOjj2CUUWpdkW0U26ds9i/Bn3VcN
         ZvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479828; x=1798084628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMTL7ySGvZTZa8mtQI6YW8cZPzNDuPZ4c6OqH1Jb6X0=;
        b=UzEXG1+5vYW+HQZRKC7ZXQM7wmM6LoX3aTwXqZlHJCNgMVODdfu5lTkGAACiXT9cm1
         mT3Ny4Wq2fC/g/pzlFVuLx3gYMc0/5CPjtbIYNDe0otlNGSzOkd1uQxBUy3SeXI1AIJt
         OJT9NL7PcbVdE5VxzYPeuqWdbhdmvglwFyseZOx3BgbPPf6ulbA9NrKESjdtRoyUhjjg
         Ac02MrDg1GSh+1g4MhESC8op8jLy0HrXjraEE1psFi5Nv+R2NSN5DMdp+9ArLnbNITZW
         2Jb+cP+W4tWSaoTkny/k6XmIbJ9PIisp6aUiJJWvezfV+3i7yNqFpalzpsh4w9SXVcPE
         Ls0g==
X-Forwarded-Encrypted: i=1; AL+hErFqp1ZnZbpt/rQ2Oy9v24d+eeV6QTPVIRFqvUnoPDZCkg7Iv1Y+KOSjFoWaFYIhU32ro7xDALYmbU50AxZY@vger.kernel.org
X-Gm-Message-State: AB4q+uHsQZGwPI9BVpSOpfUDEVyvGEsvtO5nIuxGKp26vzdN6kducPNo
	W+Fgf6dAFdGBd/i13DuED39TkDRuAN1VOH7OKCZFrdqZjg1uW0sPZ8iUtmUWuV7e1IH6RU2d5GH
	jsQn99kVnobJgrmob3sZt5x1Bm0DxK9a7TP2uo1E5EHiVmPiR4W/jE7gUnLiMab0tHCRq
X-Gm-Gg: AZFdTZcP/5lI2jyeUPRrNy9XFrQDo8IhVusnXaLz87zxpb2KznWvfMzDjma8LKFYQFD
	2Ay9ge5h4Qsdi+18+LNjyddbxVTMxqy3xKl33CVZmtE73SNBSEXO1CVg2v/Kgbmsu+U2ymi9zs/
	zLEBRGymB7UtuXdpZkeBfKu7Cef/ZAX78MoPdl3rXnnKRsWnGaDO61ql0uVKMVjzELByqMH5zO1
	nOdO3xUJZyqDXMKiB8d7JOwo72fRRTXevBMOvAnaTr8QrsapCSxKHAhKStIfVk1gfVIwsu3V/ZQ
	VnFn/NSi2+XyJSl2XcnVS/g24bb/v+jYsKyiZXIh/nHbXGkhvhDaBjFJZ6HRQ+AfM8WwHLKVSbf
	cuKmAP7ZFs6p/fPA669lvp4S9OC6VWZ0ZDwDfatq3oaar7gWr7Wi4mG40oc+TcHqUcu7N+BzM1S
	5gbd8zvxRz
X-Received: by 2002:a05:6a00:988:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8f20ff3d54bmr366657b3a.14.1797479828051;
        Wed, 16 Dec 2026 19:57:08 -0800 (PST)
X-Received: by 2002:a05:6a00:988:b0:8dc:8857:49d5 with SMTP id d2e1a72fcca58-8f20ff3d54bmr366636b3a.14.1797479827599;
        Wed, 16 Dec 2026 19:57:07 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:10 +0530
Subject: [PATCH 08/12] clk: qcom: gxclkctl-kaanapali: Add support for Seca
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
Message-Id: <20261217-seca_clocks-v1-8-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-ORIG-GUID: WX94jYNu6rTdKrZFbaoDf6vDNHfbpxHt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXxAK9OpRrv5Qd
 9iQCgxKsXuESsdqfU/MgrTeQ60/FYG8H0k2/6UyWvMttcbe7nyWcQ23QLltqwolj6vB3/IzmjTv
 TjbcjcXaEoscUiYNbNCUJnOIo4qjxwDxf6nmYDbPDlU6GYUYQZ701r2504ymiuwemtVXjl5ouuM
 9qYzUbtnGUIZIc24svT63MukQX0hj6t6Pzf9dZwgZvrtPzJq7R9qx8nD9I8/Psb5/WsiVcm8Egw
 ybFsLRiHoKBB2WM3HKkd+iaDvAaeMtEFPeqMBiGwcqRVSVg0YqV0Wa6jy9DdIeqcx4s5zcPunaw
 eFPpC7jQ1cC5/p6p0VHwLzys6alcEZpX+oxUg9EaNiYDXMU9alz/PL2/SdeZ9FxQdJd5zmQEtoj
 Rn55OVppWT8TSxbRXXtzrmgPj8CuxTqcI9YjXR+yD8xZiP//CdvhV18pQm7u88O0bUuwhbKrR4B
 NtfA2Zrd+qV+4m7IJVQ==
X-Proofpoint-GUID: WX94jYNu6rTdKrZFbaoDf6vDNHfbpxHt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXwtuDRhWOXhFs
 i7S8hR7/xjpiflvJxC+uwqz+ApeuPpuuOhStyH5931Hk4Ku/eySVexh2ZQhp8FT3+U/9jMSlG36
 J176nNI2/olMKIIFLZTKbYDBBEfx/iY=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b235d94 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JNwPRTsG3bbizOLTzEAA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The graphics GX power domain controller on the Qualcomm Seca SoC is
register compatible with the Kaanapali GX power domain controller and
exposes only the GX GDSC, with no SoC-specific differences. Add the
Seca compatible to the match table so the shared driver binds to it.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/gxclkctl-kaanapali.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/gxclkctl-kaanapali.c b/drivers/clk/qcom/gxclkctl-kaanapali.c
index 8b71dc66ebbd6d1b5fc238cce28dc0fc109bcb9d..6d9813ccdedb791c1737ff035855b1bbf029bf91 100644
--- a/drivers/clk/qcom/gxclkctl-kaanapali.c
+++ b/drivers/clk/qcom/gxclkctl-kaanapali.c
@@ -55,6 +55,7 @@ static const struct of_device_id gx_clkctl_kaanapali_match_table[] = {
 	{ .compatible = "qcom,glymur-gxclkctl" },
 	{ .compatible = "qcom,kaanapali-gxclkctl" },
 	{ .compatible = "qcom,milos-gxclkctl" },
+	{ .compatible = "qcom,seca-gxclkctl" },
 	{ .compatible = "qcom,sm8750-gxclkctl" },
 	{ }
 };

-- 
2.34.1

