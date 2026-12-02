Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192069;
	b=GI+CStaMx7xxgXC2QVsocVvpmSunnfkpj4S3JjTjId52owbJ3xD5FGB0qR5gmJDh5Kru
	 LB5p14v1+5TlzgytwzuGHRQ5kZB6rmau8F6JTvO6GlPK+YwSrNlSSZOo4iTFQ+o8Wf8qa
	 fwveYbqNryUxUxl29b+XkRS2B8m8INiorfTTJ8lLXCMxjLHTzL7nuv3hj8gB60SBQDmrl
	 8gNYaCkZbIw/dzYMUPKK5UUkHDMj7CUqmy/6QY/KM8noBKAPpsidAbOU2bqgqwvKTqAIQ
	 /P0ibzmu9/uYoFiQFoWO2MXl2swNg2svV4o9cGta526E+2kJ4XSEjXqmhVDKP6P47VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
	b=mE/FcztsPwSu0PE+OTaYqY4TqdvRRkZDVPcrhKT2zspnaKIV3+tVT7vVccf1uozwiI68
	 3IooufBx4Lm2YlI8x7Ahc1SepjfPglAyQtSeByXeBbxueRdXkaKz79matjsxQiLQZ+z7w
	 XemHlCrNefZkuHn9bsjo4igzlWPgrNAnwcfQdQ6nU/WVO2ZmVjvN803WMhcmUGp8VXog8
	 fzh6f3GFzVtphQRsbQvIiX93SPO8QZD3WgNmxsS6miQFNVCKwRlfEeMWZfXvuEy/JFVT6
	 GgHFMF9v/I2ItwpsMOSReCNjonDRFNGDVh+RHj98iOJVvTGfr9OFbCQEPe+A447jFow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFBiCl58;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9I4G7Db;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B163606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 06:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B163606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GFBiCl58;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9I4G7Db
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u8Fr327267
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 06:14:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=; b=GFBiCl58PgLgihQn
	7msRuGfRNV1E6qFtRabPqhUl6M6DYIJpmls3cfsUoaARRMDkfclldtOuHXaX1riL
	eSx6FKXpB1kdVVuSfudAUNEyhPBKPnSoiWaniT+r0RSzcpnAf2BVhZ4FUVluVvDS
	S9+KLW7PqgjCRfax6jjyvUndJGzH1cNxrV+256U5tTetD6Hyjrrn3By01+Lb61Qp
	nXEOEJ3xY1GcFfHjSXMCd80rswHgYEmxT0pSF9qXR6ToYBp2JrX1Opd/RMsJXV08
	wIvqe2EozMUO0fETGGuWW/A4R+6bzTSQasIFqZ/JZOhchscvFWB2lGsVkHeNpW20
	8QceqA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kya3cu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:14:28 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a603517dso863270eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 22:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192067; x=1796796867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
        b=O9I4G7Db9z+y/r1iKcgE3UJWYb+cmwl/njvb2JnSUiETV1hQ9lNZtCc4QrOy4u1pAZ
         9sDC/ulE1EMW7FjKSy9TQt6tnKYcl3AIup2d5dlUYkkeHxk8+i2LHeYX/fu9i93N8m99
         /eekXmMo+/h58g4ciE/h5Ym2MOGItssIv2+X5ylm30cSt5O8FmtWCU6dCF1oA8KTNEHE
         ZFoZ6njaOw0zadyConZ57a1or2RockzqbaRAwsygIHfzLg5Y6GzP3nypNV50KdkaJarq
         cRuEZOyuS3ROuh5yrBX0NePW7hv70kh6JLPGJ1V9mPceIkMFPm2gMIPMBoBuYS1nzo7p
         x6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192067; x=1796796867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+1yvymF0OvijY0TxbExfzc+xTAXbvt1olBma/zSutA=;
        b=LTnjXASigO1A7auG5j8hbXKwTadKzTjKsWf/SJmB17+ew9GPtHt/JB75/4vYcUtg5i
         QZTf4wHgY6vh+9V1gVYK1BhvGMJqoxwBQ+e2HXl/Pa9tbUMPxON+V9uztTPlepuUQEmF
         4059wG6PvNMSpg2LWcclGNlfPY7ipVXvLAofnfKwzGL3k7T18iCDmWc6qHWVFcAVzE6+
         KC1e86wESvqUfih5i2Fnzodw3Mjl8A8eGvjdsFZpEl1l1/eBfsbmb1/nsxOX5Y2qKrwN
         WWYJegQjsjNiLGvBKJUK8cNoefy2TjtI3A6+XkteMnI1ygxkCFFYX2aBwVtUc8rhFJsW
         Sp8g==
X-Gm-Message-State: APuU4Z9Yvk+OJSHSfZpge0F/g4CBsPk9e8oP/H4CCFfoF7MuyCqhu8Yy
	6Etu4NO0e1HXYKcKLJN54n/cnGQ7TsWEb2d3CoyfEj9IdHCrGjQ1jncFcK1A2o2CD2ZwTokDak3
	jtPw50SCTMO/fFlNKHplJ/6ZRURL9VPRc7IoATHQQ0fTzFMCL4JMuYBNZbLeuPbogW3Vs
X-Gm-Gg: AZFdTZcF4wocu+K4diRoiz7DlPUzQgT5TdbBsR/AQWf5dprakkrmrlB4r15+F7jcwNE
	Hs9uIyBwGgm7ZmBGWiHcPt5pmgCwPfbC2RP/WS0A48GoLRlqt64RZbZ5a9yHd9Y2E6BL3E7DOKP
	Q+VDoKvbsNmrZ6hfULxe+hoEa+xfCnDOtESLeBUopstWUbt1F2x2z4u3i9qzFb2tJyUqBY3gr8X
	kNkvwpibOtR0g6KEJAq+op+BDCqI9DnJnsxxEiFWh3xPTy6xPwejDAhV3ye3OnLoHyHUKDxduhq
	X50qD0QmjlK7H5RdG7EtWQaLX73Gvh60tG3daTR5wqxR2LwhsJXmTDAQLzfJ1hoBPgAQ7F+PHbh
	/ZhrjGvJ3iUZksdt40DvoiUpd1+RKO189e5XYb9TBHjSYUOf5VQDLYn9s/6CuXWo4KKWohZj4
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3872e1b7fb2mr3294339eec.2.1796192067145;
        Tue, 01 Dec 2026 22:14:27 -0800 (PST)
X-Received: by 2002:a05:693c:20cf:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3872e1b7fb2mr3294311eec.2.1796192066623;
        Tue, 01 Dec 2026 22:14:26 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:26 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:05 +0530
Subject: [PATCH 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
 auxiliary driver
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
Message-Id: <20261202-b4-qcc2072-aux-v1-3-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fb744 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=URzXOxsbkQoo8dNX-AYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX/OjwUD0Qm4Zv
 TgCNe9pszQ2mWuMtMeAZCSmrs77QM6WtNbUl2oBCKJluni1BP5t/CysXtjR49nY2zVwsIIw29qu
 0zdKKG4wPRwNk6oGd2H0ZzRfC0C8Dog=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXz4jp9ENAeHaL
 hW6GP7sU5IlKNKD//9z3oK0iYn2zPYa0wUs5kxnlHv64TD789BwtcnBkmbvn99YwIdCeneeLJ2K
 muycCqHpUzzMKti9aQdHqd9q+p8a6Ayj11jTOlRtZ/UfL+XIaLVsoW7a0m27fg635FxGr60RNX7
 9yU2DAZygFKX1n6H8U7qTFpP8xS8SDDPc+3fgUBXrpTvTHrCySQrCE0z1YVXlH6VtdVyG24ANsN
 0OoiVwG7AjJppyy4BETXSmoG1HKWnKB3a3yLMx+Vb/jrvs0sufArQZ6SDx9OniWgAClPtsy18FW
 NcYuQxajkVkOGf9QJKUq4r5msJMyyw4OQI04fD+OsTOlncosn8akt8NR9JU7tjXxRHBmqjUewLr
 igp2BHRXfhKfVlmw6fp/XsLJiM0tRIEHGBzsKI8kO6AiJ442QakF9Xb7umEgy+aqZa+cpkqunrW
 NJVWzdbgrfbpu8jxfBA==
X-Proofpoint-ORIG-GUID: dC5pig0E_Cz3xcN2Z50oWUJuOCMhBspd
X-Proofpoint-GUID: dC5pig0E_Cz3xcN2Z50oWUJuOCMhBspd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Add the QCC2072 Bluetooth device exposed by the pwrseq-pcie-m2 driver as
"qcc2072-bt" to the auxiliary device ID table, so that the auxiliary
driver binds to it with the existing QCC2072 device data.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index a39015290890..6e64a1b86e84 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2964,6 +2964,10 @@ static const struct auxiliary_device_id qca_bt_aux_id_table[] = {
 		.name = "pwrseq_pcie_m2.qca2066-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_qca2066,
 	},
+	{
+		.name = "pwrseq_pcie_m2.qcc2072-bt",
+		.driver_data = (kernel_ulong_t)&qca_soc_data_qcc2072,
+	},
 	{
 		.name = "pwrseq_pcie_m2.wcn6855-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_wcn6855,

-- 
2.34.1

