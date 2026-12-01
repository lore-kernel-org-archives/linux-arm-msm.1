Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145830;
	b=SbszilUGQ/mntQrRG+NyXcGEgv2898i5Yz0be0GTHxiR3CyDPtIB4/jJjloPJCGZro+0
	 fTexnYFaXvBaQxUAK/YG3/joAk8AbB8WcGcAdlQ9Wdt1NUQ7PyXt6Vz2fpNrNOpSDNaUg
	 +bimlJUwwwr6YPHt5CvuzeKE7GDF2BGl7WyiQUnNOGpZL4NdVsU9WjEBQ8W7gqyLi7JcU
	 WwzeuSQ6CVkKS83sIMX9QSkfDwTGeon7LZVvAXf6S9WmQice7XPe7HbRoM/m1oEE+i7AO
	 BYHT+WJYD4ric5CKc3gmcBUUIPekGCoCCn/GNG91xUwFm3PoSdogKAus6QJs3FQtfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CrRaHXQ84XdoNX/uQiPgr4LdUAh8L8MXlWvdWTPrBQ4=;
	b=pYe/PoQT1lU2oOl4tbGJg1cGMeBlvBJYqFART5Nsu0aPvtmekv4EncyOmYLX/PwF8Uo+
	 L9AV+pMPvsCThAKVdnAUmJ4/Cb0zuNBrWMOXaguW6w+SeQGAXWQb9pf7Dg6eBBcxjyzac
	 JAehk/7QM/mywRf9bmKVNSdyEenwXy7Y+NfWaaOjZfmvZSmb5eABbpHtrWK6SE2U8ZVIK
	 ieAc05KXcR14AF3p2mFChejOhO6IVjkBXSNS4YbHqoP3EIN0+rKaR/cHSnqLGBbCsEhE2
	 Cqzd9E/y4CX9ou6tGy8DqwEzifxtN1QJrYhIO6CKm+c0Dwdk1iBzR9XrRRdHfT6265Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YtFEOL80;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qhn1Z0VF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16181606A331
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16181606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YtFEOL80;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qhn1Z0VF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lxg085482
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 17:23:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CrRaHXQ84XdoNX/uQiPgr4LdUAh8L8MXlWvdWTPrBQ4=; b=YtFEOL80myc1yswJ
	rjdUP701h6cjJlyoYSp18goJu6uKXeo8A3ZJJpgamP3/r4lmU3SZlklrMHB3Pa4g
	lf23axtAXfjczwglYjsZOJX5fBgpn/bXkWrZ7dbEKG572G4tmDW0l2Ei/aKtuRQI
	DIqyOf8c1IR5IAGIfwL4PVAzWxZAlBdRxVRqnJaTBdI0SezqJhBSrjAMBbYUpVCW
	A6NPfJ6lEsXnZwLkRKKHYELIuRMJmhOXeir+ivDH197d7v4edWt4DlY58O6Zqzr6
	rSUDzT17EvTNLeW0I+R1nJCiAri0etw78swbfs974EQ1eOtZ0BxKpexuJwneIqWz
	QaNTug==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79nkn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 17:23:48 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso14043534eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145828; x=1796750628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CrRaHXQ84XdoNX/uQiPgr4LdUAh8L8MXlWvdWTPrBQ4=;
        b=Qhn1Z0VFsMpCKuZqPxCzrOcMgPJELRUFkYGc1x33nEulQJBAKtHZsnK17O474Rtu5J
         hH+XnnQQb4QHUryEnpgfD0USQNaLA5Mge9yuwpSp3HpfqNbnXuWO26LU/Pyga6P5IQPy
         aK+1/g8O7awIGGUuPwKnL/GMAQH9oCTZwc/iOCaKOX7LHnEwjjXnWzv6piZtYm7MeEX7
         WADjwPlQ+G13L5JYTOfJMhDdzmxE9XFQPYe0/qnpkiw95OotoxUXWeO3SHRREob4mGIq
         0xu2q2FdZYxRFcMu25R5ut+VSSUJCRaeS73cTdX2P1jO2ttm2/BxpsPa/s88b6YyRAhQ
         5VTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145828; x=1796750628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CrRaHXQ84XdoNX/uQiPgr4LdUAh8L8MXlWvdWTPrBQ4=;
        b=tqnEKvE70BLOnWrCntrZuKcLBpbzhohAXLa+1tQEuAnCr4vcqWPpstqqJo98YI+yYz
         dh5XHK3+XwXyRRtcTHQab7BoWoFlev37VVV4aZU37bSq6ro3tU2pNsGf2agohPtucWSf
         0aiPc0IKNcIxoGk1J8EIMStLPHnjwTCna8qVdjt14T+sp3SY7qou2yWVKFLWNf9Jeub9
         LG/R5nFaTsH4n9EVrekofLVfcJcsD/Y1E1SrUyCGzn8AItpr1qXd5uJg6dTuuiTFBVKL
         QcuJYlGCWi6KHYPSERnZiw7tQEnz2Ta0plxrIRcqce09Xi7zk38tZwP1pqiFge1d4xX+
         e4LA==
X-Forwarded-Encrypted: i=1; AL+hErEmT5fNiJ/4XdZXmzMFzhP9r+o/vCLc+NwHOwmuHU7cAg0lz5x6hxi+1VHiQgSvgpsXPp04xnrfYCPwdv2R@vger.kernel.org
X-Gm-Message-State: APuU4Z8izwB2NjMq0cu9Zj1mWo4+txfn83C6HMz4bABsYEsyDeCkG7ff
	yTVvptn18BgkHDh/oTCKTUdwDSoLy8cN7rABE+URWFYGpFuIkpL0cxutOJ9UmIL8z/wvRaQv1Gc
	U5cP9ymWmI9WT1zwOzNvbu+YApIIMoELJuTmpv88cV+j55HbFEqUeTOSuy0Z04KQ2Hyo8
X-Gm-Gg: AZFdTZcs7QqsqFzUz4Mb1cGyt1uU61gkqYMYv+LgHkVluuIVme2+c85bnGHVaSShZ8/
	FnrrdqzKJy389cnInAx8mNeo+eCWjNnCTYBa2DQJ6K/yXAiqUICvHoM/j4HHM5GgklIxVF0iFsS
	MCT/EjbwKPQh96JrDTCn6jkkf4vKaKUMjuXm9hmvvPh9uIxnwM54uFrV1NmhcnJD2L3WN93OAJi
	y/v4RveOr3Lga2qtSLtLhm+JomXa2CRjh83RWfG17TvDaRBW2U5P1Ae56LV2JYyW0nAMHmp5yak
	7iKTkODCcgb7Wf1H2hERgPCUQWgTV1ofiG9h6zloPTd1PLPDYFtuG9uefVWQdiPgpvsGVvn5gB7
	OirbMQmVzfonGO2v5i9Zq4MO2X3Tqm85bFRFPTZfHpuyYkU5Kv1J2GRA//GKdnQUC4ebD7vAOiA
	==
X-Received: by 2002:a05:7301:700d:b0:383:600a:4577 with SMTP id 5a478bee46e88-385702565damr39786265eec.23.1796145827907;
        Tue, 01 Dec 2026 09:23:47 -0800 (PST)
X-Received: by 2002:a05:7301:700d:b0:383:600a:4577 with SMTP id 5a478bee46e88-385702565damr39786248eec.23.1796145827402;
        Tue, 01 Dec 2026 09:23:47 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:47 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:22 +0530
Subject: [PATCH 2/8] pinctrl: qcom: x1e80100: Add gp_mn pin function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-2-28ff4074e09c@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX1mbp2e6AMWXB
 qtGihs/jZidio0uf4QOfXKuIwlOOB3c5Qv8Hu2LjHR3X2s6+/TpqPuFw5wKZFk69A1fNTTMxO7+
 WnkaU5Bl6sXc3wtUvM9vTtyuzHfZAwBSnD0Yn5YV8Z9DCsDjrPr8+je0x7ZfTo2PtK3AUHH5a4f
 qocK+jDrkbfS+8P/MDYDYeYrW5AfLzpz+nh17jcVrHkQEOK7579eAwD1AUQna0JxMVl+G8ZU3l+
 1Zi6IIW53B+sJ3KYhvFQwaOgrUpyrHbXFuIP09ixAIsB9gkX3slQHV3TBR2BkJ6c2od/8IoIV8L
 MlmbIZwEf4CgTU4DdieQihd61cWWGuJjSbom4H2uLmHOoEHHDDz+rIreEjUc3xWxvjxvXS3diia
 htDhIW0/lMNWNp7C5+uyW6HJS20+qAKlr3KlDz66NvCIQzvSCUFagXwJw5wPhvTkxF7XLoGI7gQ
 rbyRsmWOmslxeu51sZQ==
X-Proofpoint-ORIG-GUID: ZYMs3aH2vIcBTYRSFSPrzJGtoUJLx-aG
X-Proofpoint-GUID: ZYMs3aH2vIcBTYRSFSPrzJGtoUJLx-aG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX7aDvTYETSbgR
 0CXpMj5sA0CakW7wxoVu01rnNYYBrsss0m37b7DIDf8synFwqghPz77a0mdZc+iYStlNt9wudxv
 Q9bBsmKkPNeXS/bD8fg0bNG3G9tpnso=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f02a5 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=XL1tvqusURyBXG26BBYA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function so the GP M/N clock output can be routed
to gpio53 (mux selector 3) on the Qualcomm X1E80100 (Hamoa) SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-x1e80100.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-x1e80100.c b/drivers/pinctrl/qcom/pinctrl-x1e80100.c
index bfe122fc7e7942a2893c8777afd33b1c81cb0843..c701cf92b4ceda96233f06fa47bf737fd914d202 100644
--- a/drivers/pinctrl/qcom/pinctrl-x1e80100.c
+++ b/drivers/pinctrl/qcom/pinctrl-x1e80100.c
@@ -641,6 +641,7 @@ enum x1e80100_functions {
 	msm_mux_gcc_gp1,
 	msm_mux_gcc_gp2,
 	msm_mux_gcc_gp3,
+	msm_mux_gp_mn,
 	msm_mux_i2s0_data0,
 	msm_mux_i2s0_data1,
 	msm_mux_i2s0_sck,
@@ -983,6 +984,10 @@ static const char * const gcc_gp3_groups[] = {
 	"gpio74", "gpio82",
 };
 
+static const char * const gp_mn_groups[] = {
+	"gpio53",
+};
+
 static const char * const i2s0_data0_groups[] = {
 	"gpio136",
 };
@@ -1453,6 +1458,7 @@ static const struct pinfunction x1e80100_functions[] = {
 	MSM_PIN_FUNCTION(gcc_gp1),
 	MSM_PIN_FUNCTION(gcc_gp2),
 	MSM_PIN_FUNCTION(gcc_gp3),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(i2s0_data0),
 	MSM_PIN_FUNCTION(i2s0_data1),
 	MSM_PIN_FUNCTION(i2s0_sck),
@@ -1617,7 +1623,7 @@ static const struct msm_pingroup x1e80100_groups[] = {
 	[50] = PINGROUP(50, qup1_se4, qup1_se2, _, atest_usb, ddr_pxi6, _, _, _, _),
 	[51] = PINGROUP(51, qup1_se4, qup1_se2, dbg_out, atest_usb, ddr_pxi6, _, _, _, _),
 	[52] = PINGROUP(52, qup1_se5, qup1_se7, atest_usb, ddr_pxi7, _, _, _, _, _),
-	[53] = PINGROUP(53, qup1_se5, qup1_se7, _, atest_usb, ddr_pxi7, _, _, _, _),
+	[53] = PINGROUP(53, qup1_se5, qup1_se7, gp_mn, atest_usb, ddr_pxi7, _, _, _, _),
 	[54] = PINGROUP(54, qup1_se5, qup1_se7, ddr_bist, atest_usb, _, _, _, _, _),
 	[55] = PINGROUP(55, qup1_se5, qup1_se7, ddr_bist, _, _, _, _, _, _),
 	[56] = PINGROUP(56, qup1_se6, ddr_bist, _, _, _, _, _, _, _),

-- 
2.34.1

