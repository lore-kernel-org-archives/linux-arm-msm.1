Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713822;
	b=H65q1EalVaDhMFeOC0k5UtD1cvTethyEV3R5RBWABUoHQf0SuqnoyfcdtM7uTbycHVmL
	 XwJbQmSYkUA/2Wl5YWh4imtOBF84BQexipmXg6g9ljwlftxRHi5qHHfYjGfmox5Ibx7BO
	 7bnoD9AcD0z73awvF6RpIW+qMvgvl1KaW19pXviVVA7w2PlkIvFLMsqclNZJ7B0YpLFq1
	 FCIDIk+e4c5ie+Sp65PYnyKqYdcQCx4Wup82i/YC19WNPSnL4K3GFnNO3QMUTsEf9KN/T
	 9uy5cVA4RKV2Ne/x1KoBYHZbhMZF3M+mKtdroyf0eINBy0UdOf7fktrTZI11URWaqiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
	b=MozziRDOU0ndvYEJ55edLC9FxHY15wg3Qry/cqB0gFMkWI6NqWLmdw4MvDyvjJZavgd1
	 ZIYnwmTAB4a0Xj86LYtar+6Y5ofXEqoN/t1o0Ps/p2mU424xjiXQxKoU42qKf9eHk9IJA
	 UoFStJCiEY4gajZ2ufUDeHJ/cthOr3IWI4LN1KUGPHbOkIGo5utdRmJg1jDnrHgaXvMHR
	 /KSDjjyiiGIyc0w6s0vg4A6gxBdaFsv86GhAi+ajb7WgSulTPIjzAIIVYhBx56LL11ZME
	 zCku3ScekOa+11Zx9/5h8Y8yzieFWH2RkD5vIfE8FaYHQ0nWCtFLE9Xk18UHdedTBuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MclaZGzT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ok0vO+PR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCF7606A695
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCF7606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MclaZGzT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ok0vO+PR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAaW5J1498047
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=; b=MclaZGzTHKmhoyPZ
	W8hO0ANaB3RlAEMpKXlwsqNslmouQ9IT3KOURse1T4VqbsD7jvGI05BWyDC0voQG
	nWg/Cx5txPHwRxJfSD//zqywQLhBrJvzUVGDHuur3h9ZHvsJDel7sm10HcomrgAl
	MKYK95g7Vnxu+Hwteri/BtizVCvg23HikFakYZLfGndhu1G8rn9WHf9yUfntYQd2
	0zSqhB+pq/UuN+vA53vWGy219Vaghy54VmeFnr8UoZ3HgUNY42A7KumOBUVWOr05
	M6c/JmfwQpRfljP4FNLH7kxxHDoBgPh8d8KrozB9VFCDQ7AplpQzvq7Qzm3Ry5fp
	MqS6XQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5knnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:40 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso4434264a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 02:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713819; x=1799318619; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
        b=Ok0vO+PRZG7i20CCO40mQYFN9NYk+dXg4dZL595wjuro70naOrvK38kEEhZEWegpmP
         sKRfxaHxTcPeEfsrx+Fn4CQDFCl3ejxXq8FKyEY2SRA/IG9U7L6Qx5KTuR4gPvG7GsxQ
         rH5vDf4Oll1NFAxLcJyFeU8hEOT2Y4cFq790WB1pL5K+q7xzYZzPmY902qWi9qHThcDu
         KM4tYtzyLjYOAhLRkFoa5eK9t/kAiZY2/78o0LL3n4e9X/rmEmJ5L79Gd36/bgPNQAjj
         oJCcQe4HmVvVPyEWiuJLF1Bjn/+eUxotVbMALYYiPKXNPHj5PLvy+YNzLKtAITimLiJe
         VkPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713819; x=1799318619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tyZFDg6jBnJdGRE+bSgh0Rn0XOqseM6WRtLWsH5EXXg=;
        b=txNCoCMTGN0cqESaroYHGKRLiMvsadSi5pj+MgnZkrEacV652iht2KhyeLSvf9XpEw
         fXgwWdEoEhLpI6fU1JwgIc2xbYWToui0M9K9JK6VmjN3MFmUpomXzWkJJErKYBwQy5ou
         TPd2cCZloJI86H90nvPDtdgEbhCi8njpq2IHBDCKd57mPh8wRIPwcLFdvZn+YuYHD92W
         ZxnCnO+88R8QxQIuHq9kE0PGNGs0525HqhM7pkGVgNL62ydBO/BEXL/6bkxoD1OZydXh
         YH+rxvW68HUoHalmZalWs2BSEs9KaKMDqFSdKFUh3HEmC+3Nu1WOKhz235rzP77EpNor
         ximQ==
X-Forwarded-Encrypted: i=1; AL+hErFNTUPAzXclb6HxbFA0t+ctcvsDqGDJ7Ws4wWSy6ciWmJH8BTOYUAOi9gyioB0Hk7Gxr4p0N0LiBPOkyHwv@vger.kernel.org
X-Gm-Message-State: AB4q+uHNUhrAL6RbqALywScdoZFcsrRfBg0rGunQVaB/LF4DFXFaZsjw
	BRUJJx9+E7nfxO5X9Ak6gV6cYCnjkXeWYwkjdU87mu9z21J1+9n3cIIdLIYZuojKredjIjK6eYO
	sa8KVIyGpobO2uY2odPhHtZ2LYjS28B2GbkyMzJCu8orddRcgKy+kLMx4I6UfeYofyyjw
X-Gm-Gg: AZFdTZcnLgS12fg9P+1fx+KW1OONxe4CwEqVTWz71m3iaJWHEJP20anXgq5faaqw+tA
	d1M67btVxXrxd8P36b+9Mx6ao9KS3xWuu/dSqktigX5JrH6Mqi+pgQWjq9NvDSrX7rVUijMMMul
	CpMFZ/PsQjomues5q4S9h1s4WnodQhHdzgp0uqNbO7ghQydFHcfCbqdHLGiJ0sszNXQEG/8wmTs
	7btySN7tQrB9kOqYkU8Go13Q9+jAoNsR07qIyEZDpwtPC0COWjJQMNQA/Mm3R0oTTtmMoMo0u0i
	l24gR6QR9/idA24i3bmhfbCqaz0JjKmE1MOJ1Gsu8QTSmamfS8/x+FkCXcJYyJjr0LFu6hU/wjX
	QR3PtsbOraydfi8IxsXFi9SBoygcNA5Fgk5pKVZFKttG0FWPI5D5niTrzn3at2bLcEfuU6s5aTO
	8w533JJTj9IxCLrA==
X-Received: by 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr23432804a91.46.1798713819233;
        Thu, 31 Dec 2026 02:43:39 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr23432778a91.46.1798713818671;
        Thu, 31 Dec 2026 02:43:38 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:38 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:55 +0530
Subject: [PATCH v5 3/6] dt-bindings: thermal: qcom-tsens: document qcm6490
 tsens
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
Message-Id: <20261231-thermal_bin-v5-3-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
In-Reply-To: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=1843;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=DlJILnnIwPkNc9ycxMxAczmYCMYuq6dLS+tb5ah+uIM=;
 b=PQw8RNH6Uvcvt6ZbapM3moYjGTlI2RT9G+YTe1QPhzR3qLev4vABtctFrPMKfpP3KmmIVcaHh
 9GjnC+gOJRaACwz9BiW4GlDqagL/KjM8gzjRL7ZLcFGB9qP7NAZxAY0
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: 7--KQdBySFoQvSvy9OXBrQik4IqgumSx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX7bdXUrFZYBLN
 tKwwZqd7Yn7PKx+J/l7f/tpq/d7LGuR9SgUuo/S7j91ODGCPsXh9GPkPP630grpJAsmecg0f1fF
 0D7tHp2uvfEEH2me3raZtTTpTjCF+CM=
X-Proofpoint-ORIG-GUID: 7--KQdBySFoQvSvy9OXBrQik4IqgumSx
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3631dc cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VzBDfsQTI6wPN1YFWBEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX0ss3jJdNx6gl
 TkXODd3xcKkNjM5ovVlishQo1vN1ops7u/M4kQU85bk9jP4VzDNcMBoSvJR4dPfWD7T6I6aJs1k
 C3o8nE1LJwUF2GgFd1xNOhySC7MpzS8aqPhPsC/6oB6crXlmU5ED1FWxDs1SK8XG7WNPmy8C8S6
 IBospFszw4mLKAzhJjCc0hGsLdnkh/QM0Xvm2SDP3LecYMKnt6y/1dUaQ9CSVGWVqorK2i3j+3W
 V5jHuFxpuCIxcecGtg+zZQUDwBCP7QT0Ivf1a4LsU0f5v5EFoXP6ds9rcjZFGaSj5wmT4Z04VfO
 PQCiVUncOdFJf/qsS+DkNdyF62t5+ZYAKTBcvQpoJZOGWPyBS41dK7cgZ1joMTeLeRtCj/mGb6Y
 uzsM3vbQBntapZo22miWcxUkY/FFeKxhfHi7bcvkTutKBYtETFzfGmgRIv/NoEieqjBojo3DuX4
 Cr3wGK7rJsMrV/cDrCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

QCM6490 uses a tsens-v2 IP block and supports hardware-binned critical
trip points. Add its compatible to the tsens-v2 enum.

SoCs that support hardware-bin critical trips read their manufacturing
bin from qfprom fuse cells rather than the usual calibration cells: a
single "i-temp" bit on hamoa/purwa-class parts, and a "jtag-id"/
"feat-id" pair on sc7280/qcm6490. Extend nvmem-cell-names with two
oneOf branches so these fuse-cell names validate.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..a5c4eb46ef07 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -67,6 +67,7 @@ properties:
               - qcom,msm8996-tsens
               - qcom,msm8998-tsens
               - qcom,qcm2290-tsens
+              - qcom,qcm6490-tsens
               - qcom,qcs8300-tsens
               - qcom,qcs615-tsens
               - qcom,sa8255p-tsens
@@ -246,6 +247,13 @@ properties:
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
+        # hardware-binning fuse cells: a single i-temp bit
+      - items:
+          - const: i-temp
+        # hardware-binning fuse cells: jtag-id and feature-id
+      - items:
+          - const: jtag-id
+          - const: feat-id
 
   "#qcom,sensors":
     description:

-- 
2.34.1

