Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645541;
	b=JrlmD8+cbT74S1MgIyjWDrLSGyhXTf5IRYKPL8vd7o7rl/oYvMKAhnAC6CE4fELnjs3L
	 prhYawxZ8uEdZ1GXiOuFxG1KXCNkPSdfKCXaN7KTbRsLJrXoQoUbrS4XAkT2aD6QTPJXo
	 IGgxRTIojhKLRJ5DY+Uy5CyYR5czZn2o4kSGYKhw/TfpNd6lebOLVS35/llU5Z8tz+LJm
	 sahmiSMsE7cNtukAe1a7ha9FuDy/vAm/5yFyJvekjQTXdKDDcsfoYS1fIY9yDaqCLB7gu
	 85NYNRX7cz17CGj05ybMqqKQEr4NfrW5O9iDSnANuz3oZjAtuoZq7jnSL+d/HJArsyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IYQtmKEXw9oF0c+97kmd80+heOL9rRQgacOlbc/ZUXM=;
	b=vqvSMy16cTyy6hFpB4auUbTFcstBKB7IvbkA8mwopHp58jISsBmTnys8LqUIpyZRjbSh
	 AgS2cHMev78ourKHQ9AAAoySOzz/uMqLXVfLSJrh4mN3l3F/0xc2BbuxJqfB+sqXW1az3
	 scD8vZSDlL+Xml12k6JFTA3ryfwpxZXRvERjVFnLr/U7bPGgilK6tx4S9Tuv+8VYebE/r
	 laBQXOdDaSU2iwq90DbV4F1+ZztchK9f6Y77H/FShHziUYzwxbtezAkAZVPDJ1hlf5EJa
	 6QGpUc6UfeCEFXSbKx8aOdZxuBTpP7ajdHb53LZb2DP+69us0HD7ewTGzL/GsdLmkAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WvC9gXtG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkGuAkhq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83B3606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WvC9gXtG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkGuAkhq
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQDf22404937
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:12:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=IYQtmKEXw9oF0c+97kmd80
	+heOL9rRQgacOlbc/ZUXM=; b=WvC9gXtGfG8oJxwJbkrg7s8iOx2sWH4JbPyxUl
	JOHk/TidQQTWPh08ToIaaHorhCeAQDq280uEfeBOVP22s889JO9Z/aZLvtqw3tXm
	Rvpwd1Vn1UUOor9ZKvJrXG4C7ykcgWFLCn6s2XFpJ1gLuWwZJDkr6hZUY0CoP0Pk
	T5P7Cq/0PtZ6FxbUa0nUHrajyHw9hLgVT6oOoj7xnLIVvI+tRLktTWCBdOylGo4H
	FK8PuPsvrFXzbrZ6efmkSlqmmpzI34RDi/oXhxGRhC0onHW1sCPpZNpFUJbuctoD
	nOhsU4xV4jOO6iXAsCX60Dz/aLNDldtAh70IP/tfjbJLSTgQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sp1u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:12:14 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so2269454241.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645533; x=1797250333; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IYQtmKEXw9oF0c+97kmd80+heOL9rRQgacOlbc/ZUXM=;
        b=jkGuAkhqzSHtQKXIsyQg0M3hiXj6cYqOx/7Tq9TXcLCxESNM2oEI/TMMz96iLp7oPd
         /jkTY90ho9rs5QWQIRK91liK/kpozj7Uy6vwtECeJ22YVF7MDxBI4U6VyK+YASSVBkIK
         Yu6Q0D3dvy6AayRyZmqeBFc3g39NZ+z5uk1WXpe1XRvGHdJq/vMfhca6Qy2SHibpFO2f
         MlXM66uCLzmUZuPav72A3W7vNKG6e76HZVpDCx2AftJKwCkTxE4IkKL2QAz+KycCjsJa
         8so6u4nGePNJItzZOPHQafCLhakHGusDlJ4fj/P2a96EgidwX2Z9QxHFVCK3jNsRJI+d
         MH9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645533; x=1797250333;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IYQtmKEXw9oF0c+97kmd80+heOL9rRQgacOlbc/ZUXM=;
        b=l41grtlUtoTisxKsQMdOsnsElsFygiLTK+N287A8S7YYlUkowTjUoy7rpSwAVFJFov
         9RYuAjT1Uf8lx68i4dFmDsWrDWRCBBI17KQzReQCyWQk7WMhhKE3P7jxV7QWEiFlqdMY
         bPK/UXtdIaGOEjlDNsxuML6O4wmnz10s3GL6649veQIO0RkA7BuWxs9m8LdgWj37TxuZ
         msHyCbPb+2kGkGUXUpkc0uQS2qP/cbsIe69ww4bbK2pY3fIhy9+XM0tlsikL71M7O7X4
         t81uW56Idweql2DmyCNIsmXDl/Ah/dJg4Z48XZ5OEWn3Jqfcozxca8CQQGoqgnjX1r6r
         26OA==
X-Forwarded-Encrypted: i=1; AL+hErEf+rwux9TNM5L9F4aSTH9Ltg1VG1TcZ1kYr0appHQWN6RyChRJHufWi1yB5VxHV/I8O2ZB3dE3fs1BQaXn@vger.kernel.org
X-Gm-Message-State: AB4q+uHxfXEt1yqsuogsoFX6WsScYiZGxMlcZ8WBBCnEN6unVLaHACbF
	E5NbEIr4r/+n5oZXB1+JzQWdHG8E96AfXQGIySZ0syuEyIy5KVsuTVFLxi7wp4YmUqdoFS7dvAc
	ucUHlft1QsXz/c2zyqVgWB6HubH+p50Mnjx5FTSvTUAG0hL9edyIsIuuNiB0ENgnx1Fk4
X-Gm-Gg: AZFdTZdmHQWrnM9TqcgfID233BdbuipGVc8eekD7BoiexG/6nQMPe/aF2fvPywMinCS
	jwS7IHZRxG4XzNUEs7+kYWgsXEjyNgy5s2xhZtz8xaqOj/L5Kip4bLDJW6vlocR5CWmD4TB+Qyz
	RUwHBjIu3edx/bLE2jyXnNAp9CccTn7SuI9T/+uCLuit0d0WS/WWnwWxmt7wFeJID6zTEhI2z6J
	4U6ikjjlFMeTs4Sxi+KA00HUj+fRSKT9YAAcB+3dnWeqsmQMcgcPhZBYGtrGT0rTVzBc/FZZG7H
	6RH84UjYoeFUlrOV7scFa8pAAeywuTfdkVoh8UwyJ04XtIlfPSmJv+vhktbq3RNcUUapP+eylDb
	JsLZi4mAXs2HqixC+u1MeZR2bPVBm8Tx358PtYTDteHRvuhqHzjH5kwBq
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a95 with SMTP id ada2fe7eead31-7daec74ca6emr8610807137.13.1796645533132;
        Mon, 07 Dec 2026 04:12:13 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a95 with SMTP id ada2fe7eead31-7daec74ca6emr8610775137.13.1796645532512;
        Mon, 07 Dec 2026 04:12:12 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm23018856f8f.32.2026.12.07.04.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:12:11 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 14:12:05 +0200
Subject: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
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
Message-Id: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OwQ6CMBBEf8Xs2SW0FayePPkBxpvhUEqBKlBog
 aiEf7egZy+TzGT2zU7glNXKwXEzgVWjdto03tDtBmQpmkKhzrwHGtKYkJCirB7YSVPj2zSZQKe
 LRmUoqrYUyBjfxYLwjFMBntBalevnSr/B5XyF5Bu6Ib0r2S/cpVZq1xv7Wn8YyVr+zbG/cyNBg
 oxE0SFlKd/T/GScC7pBVP6gDrxAMs/zB+/m/z/kAAAA
X-Change-ID: 20261102-clk-qcom-zonda-signed-alpha-33846a18d82a
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4063;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=ACEqg/bxp8NMAFrzKnP1Fl0nkIzcoouFhzk8xrwpkeU=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFqKZrrcQkdU04X6a2OgimvSwd71f0lnBIdAWR
 vBYsL5GFYWJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxaimQAKCRAbX0TJAJUV
 Vs+5D/9uHfnToweMUHy73vY4BXyieKay89MVQKvrtLk2DPqDLcQz4ArozfOGVutD38sDSafFo48
 A3UAzI22HiaSr/m85nZh10kdUgij8qZVDvG6a7veIbnAK06CAROhZZzDIkFy16yTvuktVH4vr+H
 GJEch4dDRUnT8NrztNEEvPzPEsYNqq1/k4hyRN67A78hhb/VSM4aagkGHIGt90RYI+xdYpf7Kor
 X8dKWFvm4o408f1jBRPghMPIAgXZicUjNPwCf8oxJ0AqvVXqST3abK3e7fXsCQCdbABnfFxUnt9
 +i7kHepgDIWehA/uJmykaocmH1qU68x0fXP5n7sub9e8yb/I8GFim1db6F8VKU16MSK1x+m9PTx
 /Q1ndp2XWbCxKrwvD5n44PCCnBJep01EqqQrbhI8uLjDyidb3rKDX4PAQ+QsEIF7oG7HMAaCx2V
 4+grcwy/lmWR3q6H+kyIDa54bFgh4r4binSSbsqZ6GDdhOfALaBj4UHoypNnEev0TTcD9fLCHij
 45X4qP3Kgf966tRBPmw3d4LH2pzKJmdWdl1wW3RWd44AHMpAZ1I5EMTKUWY6nHvnhrZ1acBWg/N
 2YpU79V18A62xLSGvXOwgDCx2VgP5tampADmEf475zu+xDzB6DWi4cnOC0L5wx0nWwfoCn5msAs
 zUnkkidKss+H2VQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXz5VxX5mKRmX+
 KA4Kngozn41q1T3xsPndM1uYZVoksPGeoJTdnuXePWMKAjoYt6ACCvLWvSEQaAAV8O8v6TsmK/M
 hrEXVfmAv+H0o/ZUsV/j+UBTtEdNrAmPdscB2YQNeHYCP/iC7kWIYPAPcMqHwNtra/SQQqKNew1
 jO3Ad3j1B3r+bKrq+XghB8SfeaPOm+/imvMDGOgs910LT4f2rT2Q+OalKqstC9FVYpcAdi0e80L
 mLOJx5QlSxAFxy9gSFAN/a/TeEvvzFLBT8Q2vUfz7nCQPPc/Znf+sunEqDlzymxDV/wnVVWhUWI
 AwC3ObBq9z+Su5IWtwd8e1sGEsXoBoYO9zj6jXpXbB2es634cEWWaxKlCepYaeLupBDK0pRReCi
 8roNH9/3FU1QvW6+TIRSMdFaimlPNy6GrKR0JCqx/nUkXQj1gbApzdb6DEYfNYpXyMrn3n5Bm1y
 gN5yOoXJTWZM4oS9w2Q==
X-Proofpoint-ORIG-GUID: 31tWVo-js6iCljFCU82B3juWJef8JfgC
X-Proofpoint-GUID: 31tWVo-js6iCljFCU82B3juWJef8JfgC
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16a29e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=TJ_bevF6DlwBSmyl8QIA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX0PCMwScIzR1F
 9oS47ks9a1zz5+B/n370bYsPkQQBdVusGqQvGMdQg+xeQ/74JjCO46OyR5Ylm5z8R+hqzDKgzLt
 BRB4to0Ha44rQ7qwBUHWuxiEOeIh0b8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038

The alpha value of the Zonda and Regera PLLs is a signed fraction.
clk_zonda_pll_set_rate() accounts for that by programming L one higher
whenever the alpha value has its MSB set, but both PLL types use
clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
For such a configuration, the rate reported to the clock framework, and
so to all the children of the PLL, is higher than the actual one by the
parent rate.

Add a recalc_rate operation for these PLLs that takes the sign of the
alpha value into account. Use the alpha width of the PLL to find the
sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
alpha value, which share the Zonda ops.

Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Tested on the X1E80100 CRD, which boots without new warnings, but does
not exercise this change: the registers of gpu_cc_pll0 read as zero
while the GX domain is off, so its rate is reported as 0 either way.

Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Rebased on top of 17b4d47e826a ("clk: qcom: clk-alpha-pll: support a
  28-bit ALPHA_VAL width"), which dropped PLL_ALPHA_MSB. Test the sign
  bit with BIT(alpha_width - 1) instead, so that the 28-bit Zonda OLE
  PLLs are handled too.
- Mask the alpha value to the alpha width before using it.
- Mention Zonda OLE in the commit message.
- Link to v1: https://patch.msgid.link/20261103-clk-qcom-zonda-signed-alpha-v1-1-31559b3b872f@oss.qualcomm.com
---
 drivers/clk/qcom/clk-alpha-pll.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alpha-pll.c
index 9726e6ea7f5f..bbb6c12f5b10 100644
--- a/drivers/clk/qcom/clk-alpha-pll.c
+++ b/drivers/clk/qcom/clk-alpha-pll.c
@@ -2274,6 +2274,34 @@ static void zonda_pll_adjust_l_val(unsigned long rate, unsigned long prate, u32
 	*l = quotient + (u32)(remainder * 2 >= prate);
 }
 
+static unsigned long
+clk_zonda_pll_recalc_rate(struct clk_hw *hw, unsigned long parent_rate)
+{
+	struct clk_alpha_pll *pll = to_clk_alpha_pll(hw);
+	u32 l, frac, alpha_width = pll_alpha_width(pll);
+
+	if (regmap_read(pll->clkr.regmap, PLL_L_VAL(pll), &l))
+		return 0;
+
+	if (regmap_read(pll->clkr.regmap, PLL_ALPHA_VAL(pll), &frac))
+		return 0;
+
+	frac &= GENMASK(alpha_width - 1, 0);
+
+	/*
+	 * The alpha value is signed, so with its MSB set, it is a negative
+	 * fraction and L is one more than the integer part of the multiplier.
+	 * See zonda_pll_adjust_l_val().
+	 */
+	if (frac & BIT(alpha_width - 1)) {
+		if (!l)
+			return 0;
+		l--;
+	}
+
+	return alpha_pll_calc_rate(parent_rate, l, frac, alpha_width);
+}
+
 static int clk_zonda_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 				  unsigned long prate)
 {
@@ -2322,7 +2350,7 @@ const struct clk_ops clk_alpha_pll_zonda_ops = {
 	.enable = clk_zonda_pll_enable,
 	.disable = clk_zonda_pll_disable,
 	.is_enabled = clk_trion_pll_is_enabled,
-	.recalc_rate = clk_trion_pll_recalc_rate,
+	.recalc_rate = clk_zonda_pll_recalc_rate,
 	.determine_rate = clk_alpha_pll_determine_rate,
 	.set_rate = clk_zonda_pll_set_rate,
 };
@@ -2998,7 +3026,7 @@ const struct clk_ops clk_alpha_pll_regera_ops = {
 	.enable = clk_zonda_pll_enable,
 	.disable = clk_zonda_pll_disable,
 	.is_enabled = clk_alpha_pll_is_enabled,
-	.recalc_rate = clk_trion_pll_recalc_rate,
+	.recalc_rate = clk_zonda_pll_recalc_rate,
 	.determine_rate = clk_alpha_pll_determine_rate,
 	.set_rate = clk_zonda_pll_set_rate,
 };

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261102-clk-qcom-zonda-signed-alpha-33846a18d82a

Best regards,
-- 

Abel

