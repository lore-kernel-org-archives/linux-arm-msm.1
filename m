Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562796;
	b=OXET9kJ01AzoAYk+j4e4IVZkjjixSOAj+FTv9T3Y06lkzD/bSW+uD7tgk1/MTHa/bGOq
	 4lwqCkPckEuojPBLrQXvb9v4CuUkif2YzhlXPAuakWQ1shJA1DW42wWllbubMd5dcRfx1
	 mQgz0GYX8YWrI4vHdR5Z0u07wlQyWlQEGCm3M3SU8S3g10dYDCoIJgg/leJjp3dV3qa1p
	 0Wo+8TsPwIDPtMUeJogZEpO9LG1KqAmU/ZpeNLBPA4eu06wEa4hX9fQFbK9VJvSe99YEM
	 xksHFOurTB4q9AHqzRoj8RG/kH9O0T1WK50ETkK0pP5nEtjId3DeEn2vHWHlDhmV5YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AKJCb/VqWQ2JEaw0ebV4AxAPtVnpgVZd3D6SI4GhmV8=;
	b=Q8551r0TvR8pi/GAspX2OcMfeLfFxcnzFQRSXvmGPzuTwuYdM0XGbWSvL+VQgvUbe6E6
	 10VPktdQq/A/lbAErHEqSlNMFV1PjA3gvq+oFOm5d5LRLxQE0zetENec22IVq0rcUauUE
	 ZRMGZpSQm4X+VY8Atq4IG5GOsOPO2yH3KJPHrscNdkC0ZKpyg46412IA5jkw+gYLph9EH
	 D65ZmxxsG9CXp68wIZa+hLSB7G+RPvM9apoiBOYOFuLhTl0Z3EwDtS5C0fvNr5f5NLpO+
	 uWGZgtXEknSqSiJudLOJSIVlWOLkt0qHvgyuAWypH4Jm/2QwDyCtfm00bO9a4AJVr7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izVJKnkI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSzXMj4G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5F8606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5F8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=izVJKnkI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSzXMj4G
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu6EC2097182
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:59:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AKJCb/VqWQ2JEaw0ebV4AxAPtVnpgVZd3D6SI4GhmV8=; b=izVJKnkIS923Y2fL
	5pnpTLfs8BOdZi4VUk3wCwn5p7K7JfX9HTkMIZZucH7pQ//0iD3gyWxViuPvYa+5
	RofwQuz//iY01+F9CfVsrMOLzFjXjP7D6kJ4EVHwhKqFQwe53IwcXDx3wJvdMtTt
	E5fXLgXgnJwjLQiJOCeLP8eppo4FHNp1+u+aD2XUutco22aOgYLlEkG2WF8VRl98
	JHUBs2LV0Gk4TosArfhF8wgYZcJ3xEN2fouSQsO1GHCM7bl285fyI9pDRNnYbcU1
	KBp+WvNgJcbRYG7xxqXhbuLu3BzqB8OqgMfJivNjfrWJNmCSCbJUnFwrrF3rVWDT
	OLthPQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunuqh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:59:54 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94cf0da7f56so348837385a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797562794; x=1798167594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKJCb/VqWQ2JEaw0ebV4AxAPtVnpgVZd3D6SI4GhmV8=;
        b=iSzXMj4GeHlbanC1gVc32zpHfBASs+GG537wDVEEp+ffgybvwcXKtAYtUrEy4H8EOr
         1dp6PDM3Xm38GdlpKz61UKpEIeKotBGFxV5MPx1vtyVl4UQqc9pCg2jlBTQNeOK/OIZP
         zLR7efCD6muJBcHYwNHWO3rV9yDgbzx28QSl5YSsBi+ZE3NoAnW6un5UPtRaPqgq/WTL
         mDMFbq2xfEJi6V5DYspV+YHToq7UaYdGHFF/iNi6blYVHevjXceKHTd/BSYbFvWBGDus
         8gWc2NkaUGfjzhmpV09z4KI8RFJBv45wOzqGOtGCxmmjlqbDrk6VEEPwkXvnduXku+h1
         X4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562794; x=1798167594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKJCb/VqWQ2JEaw0ebV4AxAPtVnpgVZd3D6SI4GhmV8=;
        b=xi2GY8TuIJhPMZAVpEZTV3vfQwT6iUALRFAxRL9wPP9nSUEoIcW2yb0V6J8yAyakUQ
         yJoBsh3eM4J7VJKk4MqpjPtIbVYuVo066xubaPaW67RC3moN8XTGzkCm+GAteTCiaU5m
         S1g6ORG5oq3l1TP4CEIBWJbccNeix3MEbde9YaVpSVIydXUS07EUJDs556Em+DKyJwD+
         /+US1gjRlpyD72Qi+c9HgiWQzF54SNL2Bc2qq/CQgqFg6ZNmYxw/7lQQ34UP7VNBFUm2
         7V9XJEUqA3iyOGW2VmkRYuwBeHvIFq5KT5bXjxbqrAYJnwirrK0dVA7pFwjUXXc9mKrc
         a2OQ==
X-Gm-Message-State: AB4q+uF2c9sZxIUwohARLyGwl3hIpuTtUdzNX3F2ttyXs/3cY+xLYdrA
	xbSV3DuWxb8qO5SAtvb9PnFlGcCw0wnAYrvJS6FWEdCA8hzFKlhFFSRbc8ddJ+XUE/CTh8wFZ9h
	8lyoBnBQjp0CBv6+mtzWl+FFA/BJTHfpcelcWSIAsc2PNjzXQFZY7ni0LynsdIbGAMTLW
X-Gm-Gg: AZFdTZcp+BFRqW9RS9NVpIoQHGeTBW7KUXuosGqmEoCjYU0FTrf6nztmUdx7VlZslMx
	vauUZi84fIgdunSDX/sP5oJl840S663V2oVTOW172B/0wJT6LvqZCxA/Jd99+W3ZrsNBjSiuXKj
	Yj8FngqM+d5th9yAzasnJTHtX5FBW854LePg6bEQpYaUmfJmIkVAXj8gFpwnWpSkhpYjZUa57Ku
	hLA9ZLUCr/xAZU0BJy4sFDn3WqZWDS46O7PQtm+lcJITbFGK5ZA4Z5BnQrMgpQqlHY0xmn+FWD5
	TlNM1Th4DlDPTZPhB3S0YrtpQ8VZTapiroQZttfap5m1rZpwZ6XkZ2jsPtxV1d+LFu+F9s0FKZY
	Y7777mx55dVabk6RdLoKmIsO0JoKjFq0aVlPhEaXW0/AXhGRRPF20vahcb3spMQj8TgpLi6RbNN
	SdEaBZsR7RsEvrOUuhk4WnIVnrl6S1S+CPI1kXRKMzUEcbNNf4+KSvlHo7c/Q9gB4WjZYPt0hz
X-Received: by 2002:a05:620a:4586:b0:949:710e:2cdb with SMTP id af79cd13be357-9504e490678mr207083085a.69.1797562793727;
        Thu, 17 Dec 2026 18:59:53 -0800 (PST)
X-Received: by 2002:a05:620a:4586:b0:949:710e:2cdb with SMTP id af79cd13be357-9504e490678mr207078985a.69.1797562793302;
        Thu, 17 Dec 2026 18:59:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad58csm488508e87.38.2026.12.17.18.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:59:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 04:59:37 +0200
Subject: [PATCH 2/2] clk: qcom: gcc-msm8939: fix the 3.072 MHz I2S clock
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
Message-Id: <20261218-fix-msm8916-i2s-v1-2-7bdff80d3d1a@oss.qualcomm.com>
References: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
In-Reply-To: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=incRWBdKSW1VG/ZUtiIAunetUn09+nyTS7++IWDbcBE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJKGeO84AMwCmfFMfrljBqolMP1EYvRqf0tbnF
 BL4xY2LD1SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayShngAKCRCLPIo+Aiko
 1d9jB/43EISG63H0bCFA4Y/ZnFr+sPfdtEXQXi2nx/xghnBQPTl9jvWMr6GguX5/r7DPzKBMyRn
 5A7rP5BDPu2zpWSUAMopnFjme0hEApKsq5JH5HacC4Ardqwf+HTzkg1Ob73jRsMmhv/9CNQche5
 ObGh/tW/GBC2Ey+k/nae8w32naIS+JHT1fhRriA/FAcafabGylx/9LlcQqPWPivQ8DOhTuzjDSJ
 bjCC1kBTsK95wevypKAKf4KOUvgJlAWKCKW9rEvORhwIM8avEEAldmLHo8wvlu0QcB3gA4K/Z7w
 bFs51wycu+NDMKngUBFOsN+VAiZX1HbJ4vFpWq7ZrlYqfJSx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX8Y1fnyQxvo+v
 qH8XpX6+UBZtQSynjbbEfhM1gHF+6Sux/txa3/Sv3SUYxBPOnzg2Cmkdu0/aXPx01rJIp+s0eDZ
 /54KaLqV2TJyQpGa4GDYDvvlnc2yw5s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX/FOp2vEQ0aXD
 ok6Xi3zXzfB+5Q6fuwKdTNJuoDgllJXqLGzGAopxUke1EbyfA/g4ibudCMBowB3AWYnpN8kXtOj
 f6ZRlbBHqyJoOaPezeHlzxWzeDd7crLu5K7HExhv6eucozgBDytVkvwVCQnymvxiGBJjpY3WG11
 374vrGoC96jusLMGVRyqBINtzFYnSjqPv9L+vaFOjwyptwJkYqdrrgn1HQWXEo/nadBngpwhBtv
 13TIfQRIGSq0F8Jhd25EcTMeD7Y8vgCIvKv+BckEORANgR7tpOdGMuqZaoXSG2Kp638SnHxDSkG
 pUSkd3+hfWbXKm2ZQ1eSbDWV83OTgoYowMoFFu6F08fwc0/xDS3oyn8cM81FZnjXWoOkvmfHNjv
 NW8Z+SjQLdVUYYxLdeWbcPzM9LSco7No3g2DvfKqRr7fbJNzysWHzVoLqwwVkR2NnoFx5sPYjA5
 FB+dLx+WfcQB0+WmlYw==
X-Proofpoint-GUID: ikPhaiqDOfGolArjVaezUkjQGURogj3P
X-Proofpoint-ORIG-GUID: ikPhaiqDOfGolArjVaezUkjQGURogj3P
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24a1aa cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=h_GjNfa0enLZ8MvnswMA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

The table has the same M/N = 4/5 for 3.072 MHz as the one of MSM8916.
That is too close to 1 for the MND counter: there is no suitable D, and
on MSM8916 the clock runs at 2.304 MHz.

Use M/N = 4/25 without the pre-divider, which gives the same rate.

Fixes: 1664014e4679 ("clk: qcom: gcc-msm8939: Add MSM8939 Generic Clock Controller")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-msm8939.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-msm8939.c b/drivers/clk/qcom/gcc-msm8939.c
index 3900a06189ff..ff2c1b51a705 100644
--- a/drivers/clk/qcom/gcc-msm8939.c
+++ b/drivers/clk/qcom/gcc-msm8939.c
@@ -1661,7 +1661,7 @@ static const struct freq_tbl ftbl_gcc_ultaudio_lpaif_i2s_clk[] = {
 	F(2304000, P_XO, 5, 3, 5),
 	F(2400000, P_XO, 8, 0, 0),
 	F(2822400, P_GPLL1, 16, 1, 20),
-	F(3072000, P_XO, 5, 4, 5),
+	F(3072000, P_XO, 1, 4, 25),
 	F(4096000, P_GPLL1, 9, 2, 49),
 	F(4800000, P_XO, 4, 0, 0),
 	F(5644800, P_GPLL1, 16, 1, 10),

-- 
2.47.3

