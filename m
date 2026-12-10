Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871867;
	b=V8BZjUfehW99Gno6IOTkM2fsvDtvW/7zJ1qp0+OALQ+0ogdZVfvPFnORzsc0/hZDR2Su
	 KrfTnSHHnpGrzKdKIIU4cMH1b8NORMsCRp1oS0WNX3H2YJX12XECluYGuLK9Xxs0iIRX/
	 d7lgcchLbNQ1Fd+JPAJxGB/fOU5Limhhw1oAK097Eex0mPGKHJtjK7Zd18ICUSqmhTGUs
	 SiCDb0BQftJMiV8Ct+kS5QSI4msiDiU4/7G1hZf/CJiSiPW7bEe8xoNqEFdvlgmytzCu1
	 65b0MNNOHBTB6ZykgJAZsAIuDNb3HpBm2Ax92ffIWu7xDAImOMrCxN/CO1MTucM1xvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IbnlXab9AVjCGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=;
	b=XSzYnvX/Pe5vUrhNdXmbWQN/KVAcg6ChI5RqlDruRUFrrl4Oegfd8FGJmV2alsQQfH8r
	 ZsLg7UfiabYqIWuDze8pJbqzdzvHV51XuP1e8pqhZCKeWi+g6uS0w9wohad5tg+kjY2EU
	 +EeV5rXfHvbA1IDAU9OSil2ENLsOyaPcmc33aBU5c2e5Dk7g/VrzmMfeVNYDchyGyJFo3
	 0eaEH9+VV937jAYUucykUbggwZGOF0lxROeD1pVXeCY/sk7I8j2NkCaVtioNYzYFU8CKQ
	 ieDHZpNZXw9chM3pygSv8r5gIadY8XDqTY6FBGg+Z0zZ+y1nZ+UORqsNLRoQRar5Ncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YDLLF44Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8UGjXWt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A37E606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A37E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YDLLF44Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8UGjXWt
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9MewWb1062992
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IbnlXab9AVj
	CGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=; b=YDLLF44ZLIbLnkFQWb+Z/o0Hugi
	jK2PsAiM2ElREczRmBroMqokSLeGsBDnJe9qalfx7OvIhO5Oyzxtkz7/tpSCScl6
	SDcVbDbBr/+FeO4ptZilaFsRs6uk6zErssPZMVX4ts41MMujhLFVvWHnPa2OP0fA
	I5O7k86ehoZKB/cGwKCugAI9xD3H1Blins9/14shsGrSCVaP/kvn3aFzYX44nrnJ
	Og6r9IHT49VQeGpzPC0fguvSs5UP8mY9BvN1/bOM7jPIhdnbf+c7rJkUEhFH5FcA
	3tmiT6ceqNEnyCS6BCaKvUGXZBT/0zIrLEXCa+/zW/aoLcPamhB8FenzdUg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqusgu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:04:25 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38751f8cc15so2901975eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871864; x=1797476664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IbnlXab9AVjCGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=;
        b=X8UGjXWtVguMQenDuGJEQPGVsmtuO0BXRtzqWOdxEx+Z60ct4Ngv3veU6URn0YQY5l
         jF+G/a5Rcf5w+IQZIsRbrONSB56EvY1I5PQTQgg/ABkrqOUA2bWR1eHhDNByOqfWpkKp
         +26iURDUHXXn5ieN/vvG0Pnzcequ8lOjLTjGxg5uzaW7wbpvzUla45WbNLHJZ0F1nseC
         Bc7ON3PGhD3FfQzvusKOiBr/6mH56asmLtkFKwl52zH1/2PiPXwRCXRUqiBQwSFOz1rT
         juOTkCpjBartIFJnkBl0irjVMM2dfn0Wq8KBTAZ02LY0W1/0+JTcGMMoxsGfnXCBxZin
         mwBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871864; x=1797476664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IbnlXab9AVjCGnRemL2e4wm7a1tY4/tQDGcwaxdtdVc=;
        b=mUti/5/7b1qKmoC4DIbjq4DBarM8ll0/nc1g4JJPGRd8vEwowPpCHoEX0+c9FfSP6V
         59LQkl+91c8zgkG1ltRzwbcAbIVibnJ710j3hm1PeJJEpHElkUzUPqPi8x1+TeOFKlPI
         BzagWHgDSwd50L1MTYZVV3vrC5DmTUsQME/ZRWTzNesK761EIMoBRLSlRGV6564z3jXp
         Jed7BySmcgXQrHpBvr9bD4Jv/ulBocbfsiex8zXI9NJYI6mvzePS52HAB6+6e9fjhciK
         oRjYUsrnHF3u9MPi8/2Nk7W2swBoyugd2HXfEvNjvKM/Xu/xCOuJJ2lMACz56fB2kdZe
         RngA==
X-Forwarded-Encrypted: i=1; AL+hErGfwv+Lg83epMBHH0vrlYqw/fJu4b27pNK/MkOIrmguTfDIdbMvivM27HtE+kej0TyRUG+ToMErRUwWjlbG@vger.kernel.org
X-Gm-Message-State: AB4q+uGF5MscPQ6jvSQVPRZWvJ7rlJMK2eD90klR+eroS083ySDK2Run
	cY1DxlC5K5FGzzgu01zm7ayGoMCa7ydtIMEkebZehyiKZSd8nQtW96sXQb3LsMti1ETliwXibe9
	jm9qkYeNwXjlYX5OloF4+Luuc3OuraQUgIm00N4EWZTefhR2lPKf7CS+iVx9GwiL/tLVc
X-Gm-Gg: AZFdTZfy9ozM2hNJjNFhnBPHYIbcOy5il+6rbhRd2EtA/yDS2HyTpeTowJQtaCMGs0n
	JjAYQOaB26s4ByBJA+V0nAjkkuKXWxKsN0QgXyNg4j5Rz9dNlqu36/6moDjwX1nedWDPcSTuu+X
	pTAfNSTOn9gXaLaocEgXVu27YJ7cEA0BQsSyc43unGf2Y8L3vLuqaNcpPsfVHIBHuzgf2oJSK7b
	rHtmG2iDkvvpuh6l06oBhGRZTGAZ65bRi6dIMFrpAyj8sBWjYCR6ZVpDpkHrfPPmFLK+Nk6T4JZ
	+pXXPj3k72tmXj5ZJw54KNkbBJphmhn0pooLAZxyAbrC2cSnNUZUOYPMVvVUktS5BF5DOa40Xfw
	Bi5GXuoksKKtYkGxMag42/AgudaTrM+flyDZGQPjaXpTjHHDKEIVCke5ex2BuMHhMdEIML5fZKq
	jLYzNP5tf1atCVlfCvFfxrdxtCCdB9HDRP
X-Received: by 2002:a05:7301:a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389bc521176mr4615462eec.14.1796871864093;
        Wed, 09 Dec 2026 19:04:24 -0800 (PST)
X-Received: by 2002:a05:7301:a08:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389bc521176mr4615439eec.14.1796871863549;
        Wed, 09 Dec 2026 19:04:23 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm28560747eec.3.2026.12.09.19.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:04:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 2/2] soc: qcom: socinfo: Add SoC ID for IQ10800MD
Date: Thu, 10 Dec 2026 11:03:58 +0800
Message-ID: <20261210030358.754233-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
References: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1a16b9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=8O4kevt_fm7_7EvLlBkA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX6WpCH9ju4ILg
 ATUMeK6rSF1WrRP8EhjbMAV1/34Ioq0llaoj0sC4xvXJrsfv+dQr0qB5yYv2Zm3Y3OoNmjCEIpx
 0VU+25h20okxYtaRnevOk/ZXD7m38Dw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX75HzN5Na2YNe
 qKY96FXfxpiq5B01Yx5R8lyAP+/trNtTSHCdvmZSvZZ2CIw8sqTOiigdp1EO8rRO30ZtbeF06Vl
 gHWX/vo5DDtZTd+Ifa/4BvN8zv2rbzWI5IB1FAp2laNmk6T/KjCau9vKLDpXJJGhMDX4BEBvY7O
 poPBnXTsoF6/qwT0O9KvrsnoAk6xWtrId8UMhaqNJ7qgvlbvpja5yAxaxlt32xtWCPgmWGYVHKp
 1mHsaCh2BX4HG2ci5sspsidvkhrwe5XzcGeTb/YT1GtkE/G7t4hFzljtQ3VnxvGai1aMbA2Dmev
 5K8Y9Y/YchOu9s4FKkAcPhgNjfR75/us3C6o1045xco4j0WTnzZRnY4fpqT3osQAZX7u6yJpJwl
 UZ/TdtKcnxSd2jklt8+kC9rSl6dS++7ZdRmo99eKIv3WY1s9Ltq+2Ktizh/OJ4VhyX4xs3SNpXc
 PXOnB0pOVvTrzyWmlsw==
X-Proofpoint-ORIG-GUID: 90U6u5mUuJvRi-QUHkLnjMCXPeegq1hg
X-Proofpoint-GUID: 90U6u5mUuJvRi-QUHkLnjMCXPeegq1hg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100011

Add SoC ID for IQ10800MD, the Dragonwing Robotics SKU of the Qualcomm
Nord (NordAU) SoC used on the IQ10 RRD board.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 37e6964639cf..f3c689905d65 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -586,6 +586,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(IPQ9630) },
 	{ qcom_board_id(IPQ9640) },
 	{ qcom_board_id(IPQ9670) },
+	{ qcom_board_id(IQ10800MD) },
 	{ qcom_board_id(QCF3211) },
 	{ qcom_board_id(IPQ5211) },
 };
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 764eac66c74a..d1dbf2bf4ba9 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -203,6 +203,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_IPQ9630			779
 #define QCOM_ID_IPQ9640			780
 #define QCOM_ID_IPQ9670			781
+#define QCOM_ID_IQ10800MD		798
 #define QCOM_ID_QCF3211			801
 #define QCOM_ID_IPQ5211			802
 
-- 
2.43.0

