Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593233;
	b=RzpYQOfWRfiDRQS+9LkSvZ3czeiwDUFu72CHOg///4OzUDz4U2S6dSV2CB4o8GiY+CCr
	 ipiKbhKAsDbCUNxOxWhqKkuevmFUrao2JUMkKV4oSbJNNovqmPUZVI8ity/pgrLaGpzmC
	 N6ej3S2eWLta6ni9HDR9VMNPQVlJdA5kOnDuR3wj7pU7Ozjo8AYa1MRu9a6J+eswkDARv
	 o+fXCiU1aJ9750pFALvG/SliKz5PIj6mL3tg9lfIyguOrh6OslZwQgGx4zMrJ1b3DZ6/b
	 svuGxoCoH1B/2fhUL3i3nmO45qpTo1KpPrQf3DjSWFFnQ6OuKuf9hJgCxb2vxNfiJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mV3dUQ2dPfbul3U7trTjgM0ktPA4N/LfAH0WQPFAm2I=;
	b=UHvCX6ixPf+r25bw6aq/1eGudZc2uKvvedc9v7uN/hbUj7LYQzsDZLokiRKonqf9QDMu
	 JpA2eBUp20GYiirdNscQzFNrGiMAKphR3MwrTsv8NfHWVb8rPkpilg6/87tOaPo3624fK
	 fL22u/5OBepfsj0hYJ/7Ac7Cq/wNZkzzV6t+FCqW7gFytVXq7b5vZaxl/s8fTThsN3sfE
	 iwAs1l547Y7h9Y35zrEFG767loVefXDHnjaJQszJSsRZvjPS4jE6dMYP9d9Y9xqlfDhgd
	 Jr07MxGDG2h9LAm5e6K7nC3A7/4//P6cjQMfkH/huWylFOGeSZJXroQsq81xiyawTxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDsIoE1w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki0azt4U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36600606A68F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36600606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDsIoE1w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ki0azt4U
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q73n3189162
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mV3dUQ2dPfbul3U7trTjgM0ktPA4N/LfAH0WQPFAm2I=; b=XDsIoE1wf75xh/fd
	CFtX4+U/N8PIrc3n6O0WJSwmWlJhfEslKkMdlX4Wb6kUkvDQaMMbfz3tLLGo3ntZ
	B3j2glzVNdQ6v44vpn5u9jhvkKPGuuft0OrqKH9k5NHQeXYsHZ6m2jvnn4aSEI4b
	sK+b4uyajcBfcAmr7LgZAV0ApZRhuF86aOPS8D6FyNQxRDgn8a86EEH9pv6WjacS
	PRXX7+slPIxWYkCZfEXYWVPWxA/aYrqd5hKENmb6FpJzKwVzJvPjInxco80sev00
	KgKBV5MnpTGd/yeTq3s3ztn2RvhlWnGEJ6jJxDQtoAuD/uzdftErLAGqUOEvdDZc
	zl1KTw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313ygd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:27:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so427007585a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593232; x=1798198032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mV3dUQ2dPfbul3U7trTjgM0ktPA4N/LfAH0WQPFAm2I=;
        b=ki0azt4UVpsfd89vJr94yAuQDgwZNZhdzcjPQt5YzOuABetOjReg2yjfPQIVv1g4lx
         nLgU5USHDrGB0F2X1Q339pNrlWl1U/gjGjdjTV+mNm1luI5y9/xYPR4nonb7HAYcGUmw
         NoiWBKDVALi+9HRKmcs9af6aWgR/sABAkpDeXm80eA7aKlj+Xp9ESXIYn4uakAUWWZwm
         /uYnLlOTVbcMd0q/0qtnBpbvgw84Ai4RylOBcJ+megzqMLdFQlfHUdQYH0AYSviVXQZv
         H2qQqmjKKTik1nFo7fMTB3am0FquyENfR7BuLq5sPRroZJhJpwkzZdo5F4GbQCYeXqHx
         Xqlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593232; x=1798198032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mV3dUQ2dPfbul3U7trTjgM0ktPA4N/LfAH0WQPFAm2I=;
        b=ibCyXOqrY0pCV7d0KIMtcXzygCX1Ewb1nt7LIcNeSBQbDGjHSFWqQqf89suVsiUSR9
         2TExB1D1gZSyA4p7prgMZojJdMkaTAxzD9URRjhjrGFP42pCM2Ypwg/eHl/7Xminkz5T
         ck7uCqD8hPESP4H4wMIl1kKMQOJjqP5a3VjAhBKDGJ/LBSkY0AKPu1n2fPu1xcY+S4Iv
         5ztQ7U9DVWGDVXuVLDmlJD+lDa8DQ1y3m2qzxl6W1weCb2hWyLM34iuxqK45NDyFxzsd
         fmJB9BHFofJ/ExeDf9aOC/dwUfMWi7kY1nykhAebYwSHfJZLuDK3yrX0paNlZGlppRLU
         emSA==
X-Forwarded-Encrypted: i=1; AL+hErGFGBBYXkzDkvKWIXS+t7YbpqqDmF1leAZZsRUfF6NZ2ZYiYjPX2fVt6FeXn8gpjwGJbo8yRDFBAvVVnNcf@vger.kernel.org
X-Gm-Message-State: AB4q+uGxljK4wbck/nB3JWA8M3OmI5kkPujMfG7Gg/KW8z8/9Usa0tQZ
	OOaWPaQId8gbeuK8au+MZNfGeCDm+81SFtSIjS2wi1T/snpG/5m6uuyvA2RFHmhOAYfdpkXX6cU
	EHBIZPBqLGkV8kO9xLtxjn5V3OvFSgAc6LzuupsAb79m3b+NrDDAAocReXYUVSHGEoLHr
X-Gm-Gg: AZFdTZfQBxTp5AkD0kor4ibyD2qq1JFX8HNeHRM9f2K9f1dCHuH/YYpa8S9X2L0s0/C
	j1c+tj6gl84qJrygjTkIN4KL8aw8pqhobsWIi6x6zaE6R6woULb7/y237WQBNzCYuwyml/Pb6z+
	8x0zUQcQLlgQG2N6+ioiqkgNRSbd6s6g6QzK8YovDAEJln3OkmagKkmBo1HCGwQOFKWVejCavim
	UM9aQGX3CPPD/GXowRk8Td2SCagAX2LozpLCm3/2Ulqx82RznYA11U6WSWo37Cx27O98p3Sl0FS
	QDhhVaoqfIKwmHCzimAe2BSNXeiEDThylu+a8xJB3JZ/qxk22lBJ35GhRnDm8OAKTdX6YBnYe77
	ylM1jvKP4PfQk7+LUbwTyB/g/YVFATBb1yD/LlSxEJTzA2tWigHt6xq5axkRdEi+9NdwwKylJlb
	ej85qn0oR2f4i00evetshtaeYimxsKbLhbjn4Q/Lt4EEUCwsW2weSvFjdScWGSYfP2LPf8Iyz9
X-Received: by 2002:a05:620a:44d3:b0:93e:920c:c00e with SMTP id af79cd13be357-94f10f57628mr897917785a.21.1797593231638;
        Fri, 18 Dec 2026 03:27:11 -0800 (PST)
X-Received: by 2002:a05:620a:44d3:b0:93e:920c:c00e with SMTP id af79cd13be357-94f10f57628mr897914985a.21.1797593231184;
        Fri, 18 Dec 2026 03:27:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de496873sm18542761fa.15.2026.12.18.03.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:27:09 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:26:46 +0200
Subject: [PATCH 05/11] media: iris: refresh firmware buffer requirements
 before allocating buffers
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
Message-Id: <20261218-iris-sc7180-v1-5-2600d5dd35b2@oss.qualcomm.com>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3669;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Mq6DDw0qEbaQaK4lltkxFjuNuxNyyx1VchCwYSdC3tU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJRiAv51x6mSTJcrZpFYssFhAPluISusYBRlqL
 QVHuP0bQNOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUYgAAKCRCLPIo+Aiko
 1TV3CACeni1nAreVWYo4KjGpJ8gDDv7ARociBLe1W31CQX0h0a9hMDW2G1HJTHAXEdG6km37Usu
 7Cp7hJEeputz8H9eDNkQXIS7it6LpAAkPf+FW21KokNJQDKpF8gmIXYCgkm9FuFMAO/6RscOwc9
 3uVLkrHIKKC3QCgIHaKCDqmw5ZsinJzpXJh08JJA820FoINDNaynrT2H42So9g4f39EX9KXQVfZ
 4AcQ037kfHcuMdDtlfIsrUnjMnfBbNWPQUj6yrAvwZ2E1IyozocTFnSdfC7UYaPOdAIZlrcNjOr
 2Ij04fpjugN10Mns505BK9g+ARhE8r/v93+GoLbq1COgGQFH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXyPj9l9QdDtEe
 NfpcdSHJ59yFAvNe6J0b2ciIKXFug9p56luwpQveNCw/QIAcglw5l+fdfO2LposhjJGWeVKVMiJ
 aqWqzTU7k+C6xjOinWMLwDbf2wGXb7I=
X-Proofpoint-GUID: 8K5X-slQTlggC_HsNvj5_UfThv3Dy3ga
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b251890 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=4Id_DhCTrBUtCc9sxsoA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXxazYKUJWCP+c
 WL/zZADJi8okxWPG+aXsOoGmODiGtAkZjHsyZThk5uRGaBtWHHeI7c5bg7CQyV1+yhwX8Sz/exp
 ULA1IhWMpAWmdV9DVoAPJZUqHK65rT3OsVe4F3eactiyrQc9BtWpv95iDwVOOa2aWdT0fuJCpMt
 PTOZULkO5EdsnxHdxPMTQE357yjVei1wXvGn0rPqbKzfC2sN+U3yOsMDzrbAdESh7lc8hVx4xtv
 PXb2abnPm0HBaBVs6s32abRINjNQGtMWofIkJN6nptwkSFdbyreblVJmxm7WIFjXvk7YehWVql8
 d36SYRpy2IT9gAWyRm+VbvZvqjtXMCDsIowKGmCQZFfHzefYQLXpOSBAs96k4+Q4jrBRr3Ssxu+
 7bBinR6obGu0soA/5JKzfS0dbDiabyzdYE5JusVN5fXkOXRKTotal11UqpqKW5lD+CrnsLTRB6W
 k4gfmBlflK99xwXW5sQ==
X-Proofpoint-ORIG-GUID: 8K5X-slQTlggC_HsNvj5_UfThv3Dy3ga
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

On platforms where the firmware provides the internal buffer sizes, they
are queried while the configuration parameters are set, before the
instance capabilities such as the work mode are programmed. The SDM845
encoder only asks for the SCRATCH (bin) buffer once the two-stage mode
is set, so the driver never allocates it and the firmware runs without
it.

Query the requirements again right before sizing the internal buffers.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c           | 4 ++++
 drivers/media/platform/qcom/iris/iris_hfi_common.h       | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 9 +++++++++
 3 files changed, 14 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..bcc4c5feb4a0 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -518,9 +518,13 @@ static void iris_get_int_buf_tbl(struct iris_inst *inst, u32 plane,
 
 void iris_get_internal_buffers(struct iris_inst *inst, u32 plane)
 {
+	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
 	const u32 *internal_buf_type;
 	u32 internal_buffer_count, i;
 
+	if (hfi_ops->session_update_buffer_requirements)
+		hfi_ops->session_update_buffer_requirements(inst);
+
 	iris_get_int_buf_tbl(inst, plane, &internal_buf_type, &internal_buffer_count);
 
 	for (i = 0; i < internal_buffer_count; i++)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.h b/drivers/media/platform/qcom/iris/iris_hfi_common.h
index 9bc5221bd0a9..71cd5edeaeed 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.h
@@ -122,6 +122,7 @@ struct iris_hfi_session_ops {
 				    u32 packet_type, u32 flag, u32 plane, u32 payload_type,
 				    void *payload, u32 payload_size);
 	int (*session_get_property)(struct iris_inst *inst, u32 packet_type);
+	int (*session_update_buffer_requirements)(struct iris_inst *inst);
 	int (*session_open)(struct iris_inst *inst);
 	int (*session_start)(struct iris_inst *inst, u32 plane);
 	int (*session_queue_buf)(struct iris_inst *inst, struct iris_buffer *buffer);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 54abd4550117..08eda68b8a99 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -1151,11 +1151,20 @@ static int iris_hfi_gen1_session_get_property(struct iris_inst *inst, u32 packet
 	return iris_wait_for_session_response(inst, false);
 }
 
+static int iris_hfi_gen1_session_update_buffer_requirements(struct iris_inst *inst)
+{
+	if (!inst->core->iris_firmware_data->query_buffer_requirements)
+		return 0;
+
+	return iris_hfi_gen1_session_get_property(inst, HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS);
+}
+
 static const struct iris_hfi_session_ops iris_hfi_gen1_session_ops = {
 	.session_open = iris_hfi_gen1_session_open,
 	.session_set_config_params = iris_hfi_gen1_session_set_config_params,
 	.session_set_property = iris_hfi_gen1_session_set_property,
 	.session_get_property = iris_hfi_gen1_session_get_property,
+	.session_update_buffer_requirements = iris_hfi_gen1_session_update_buffer_requirements,
 	.session_start = iris_hfi_gen1_session_start,
 	.session_queue_buf = iris_hfi_gen1_session_queue_buffer,
 	.session_release_buf = iris_hfi_gen1_session_unset_buffers,

-- 
2.47.3

