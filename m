Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327387;
	b=OhMW/E+HDeB8IurpFuFNnCLTKrxXLlkjvyrvyB2ZyYZP24qzLrpxH/wUqtR1qYa56Nld
	 MWLRl0YLhWz81gRTZrsaca1xo0Cn+yWu+js+8TcynVYSH8IYziLfwvrJEyNM8CUgusAJP
	 bMwekmp97LSRCRk9phyqPoIL7T5F8D7wZ1WfQAcjKnpC64VeDD0GhA2nUlMZ0J7ZWpuod
	 JWfeA+YpE/bqGxaqGwteaaOIAVbv8w8krKVrTq9nwT2dNZk6S0cb98/UJlWhgCJVciewY
	 Gqzvd5tLuJMaxgS3q7Y+gsbGhoYf3/oIqsb18XpwgXAoY4Km/bgoXAY7w+DSm94udUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MSyJPjq5OR+Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=;
	b=Rn+bASOu5pbJ7iqzeYjockLemSjLE7akBvS77JQROTabPQ8Jf7+ag2ncVtOxTxeprm18
	 daU5oZ2aRsoePwwVNHj7xmLNRNaB9f7xS5RsQkhlCP0iepRRfldgyLg1pEhhB3Jk5mf5/
	 3uvkMeACmo4xUxxCu/ZlAnVez0gUvIbbKt635a8aKYoAH43M8adS8C71x/cifdAxYB+Ut
	 mY6E8iBpX2/gO8dpcgWVNdQ4OQcc+crFKerG9StF8LedARBB13EUHVMkhUzv8bhlQ5I4W
	 v3c22/N5hoLUV37gZIYRczxhLoLTlKCAX+dL7ZgPATtXpNcL7dpzSbxMG/8M3vzNKrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=noZKHlBB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blDtjkxT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82677606A68E
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82677606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=noZKHlBB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=blDtjkxT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9CCMo4125896
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=MSyJPjq5OR+
	Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=; b=noZKHlBB8xYBZpMmwgoi4+dbF62
	UnX4PfyI8TBWDCEArwfJwiM6mrQIPwQh8st4oNjRelccgxNz+2bVogkrOScWsH9k
	yUWIKI6uN2ols4moFZo3w2gDJpItCVc+Cm1+XrzOCd49MIrgBi7GzBW1PLEJw/dm
	wDwLpUptCkLVcsFmXjanPvOhtayePr0Ntd7rAGOBKTyMUONA/xlkSvDqo7Hx2Noy
	cpBBsyVbutaQhp3kKuTxTPkhknCuIpze8ldu9i92S1XWhY/n2Tq4h/wXeG0N6q+X
	/xdYcbIXbVxll4b9OHFZbXbHEkL3cl20OwPidGAb/IHfl1Qr9t2Heqsa8WQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1y3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:26 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d32919a3so12526176d6.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327386; x=1797932186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSyJPjq5OR+Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=;
        b=blDtjkxTdvUDzIKKw9W9ccrZPT1y3qXnELfTDDrGhNFiaDwtcTt8rBmMok8m7U5jjX
         SJ+tQ8xrnZjw7pGj299Q8glmYfHtSstflvH0jXxTDs8Z0LBfrGst3CAPjDHms1fAb99B
         7hlXzQOh/3/BU9VgITOkrchnVxvobHwCxxcL9N0X7WHhu4r/VIzUqEY0RXMOYLV4W7aP
         6owds/szObDlj1UcFFRN3GniKRtdbWsbHA9UsGMvz0UGjUoLn4y3oCNyjNQIsDCCc+6J
         ij/lxJAF2EibPfpLyAJ55KReS4cmGvc5gpdvBlDx3iP4djf6g3yTIuXQ4eKHYeGBNhr0
         KhsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327386; x=1797932186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSyJPjq5OR+Oo81w2Dol59pP8mNQMO9KcJRHinl09vE=;
        b=puVYUnO5WfXgy8xIykWeurzSQI/NvFFtkBmpKtaKpvX112Ws8fiVNksnwNd9j8yeTh
         sY7c0mimIVsNt4/ENGHZWsAcc+vNV5evGgOLY26mB6VrvUAtKFE0xHAt+7Qkp2k9edG0
         Ermt8J0ejnpoiBjlbjg+M0d5xVVF1nRbtDXsmwmQ2xhm4xYho5BcGgqInovSH4oU7oLw
         lh47Rlq8h+KUrw9RdM01irHFbGtSOrLdUizf/dhx4zPEKuNzF4BNMd09yb+usH4PorMH
         J/hAW+ziy4USigj6ddob5gQYcC0ULEwDZNLQzrJzF0D98yszqo3sWD6JwO46/5rIyAfX
         9doA==
X-Gm-Message-State: APuU4Z9Dutot07yZ81symafXl9PxZzIG47dgDqs4b9uVAdqhs1eGCeXo
	uaH8hXrPKqSdOiCuTL+/3c0RzWvJwDqGp9cpVuImBz0j+h9zagLVUaxDt0as5UsKV9ptv0D1rSr
	UICUi3XkeFs6YSfplgL/usiKDgcutdgyWZACONeka9AoX3EcRhjJAfbW5ds9gGeMUT/b8
X-Gm-Gg: AZFdTZflGVt8OIDa7KNfsCWMNJuzSif26iSs2/zdCqk5pQpRXIhaoE0Ouulv58csbyj
	QmWs2ELDIwbRpu+PJQqoIZcebIxEvmkUkkdgYUWuhWjVjdmeAHj4Qbh+CKmqXEkz1h++DkCfJ4t
	mcNQJrBanCQTZknjrdBQo4MglgDu0k1N25y65LTTnJHczc8IMRdUZ5CJnWWj1l/oXQPsm0ACG7Y
	LeXE2GGKWovP4mTr1aizX9FFd0EScrsEtdgqTrJPOxMmpTLhVSYJDA2cEVX3hNFVWr68dVZawNQ
	bVerq9cZ4JzlOfqPDVdkKP2yiY6mSrNEbCFgYrcos985rf5BH1QEZqotZFkEmT0uxH9Jaz+zl8X
	DkPQk/z5cSJP3e+rH7LMUhEEJhHOz5SnmHHAV8sERTl7nI4o+LMvmmItLt24njNhASzoSLxRRww
	==
X-Received: by 2002:a05:622a:7915:20b0:560:2217:32e4 with SMTP id d75a77b69052e-5602217379fmr88837911cf.0.1797327385665;
        Tue, 15 Dec 2026 01:36:25 -0800 (PST)
X-Received: by 2002:a05:622a:7915:20b0:560:2217:32e4 with SMTP id d75a77b69052e-5602217379fmr88837641cf.0.1797327385077;
        Tue, 15 Dec 2026 01:36:25 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d72bbsm37022966b.83.2026.12.15.01.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:36:24 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 2/2] interconnect: core: Make set() optional for providers with commit()
Date: Tue, 15 Dec 2026 11:36:20 +0200
Message-Id: <20261215093620.3244788-3-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b210a1a cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=j1NOThVipn67cEkSngcA:9 a=O8hF6Hzn-FEA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: 1fX0TnJyzFKAWZQZydvPBU1ejoIyJI6Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXzzbuYp7m9OoD
 0sY6foqS3vX12KoxKHU4IKXQZd558HlZw+HARhqmGehuy6WWZpYIoZ2yOhzeeZiwz/FzMkKwxrV
 BgSWjvzR9U1l0PZpTgZ1DkP8AgRVOeSS+dTKA9oorqwL8hW2aagRlWgtEsaEU8px0UWJjt5jfp+
 cp9jlBW/EcPUTJA35Az6AtmwAQjJoz6NHg0OcCg1U/QnrcyBinVAyyYb1tO/fnKd75GQQnTKWfF
 Iu46mbs0H58gcmlDiHLJwTepR285Loq6D1t01gcFiPUQjJwQEZWYrZNefFe2amAoFCTkESdummK
 UE4X2wvC/Xka2XFhQXt7ycV/EQBgN3Gz0QKW80lKKtCxhJfK8O5sYGRJwOwEK7fcioaIzvR0WL1
 g7MuiIyjy5aKBFd6ubhTFU1LMoK6I/K6WbJ1KM1nzqUhlt3VSAB4ADhuY7MmxJaiffpAtfZ5y/F
 5PlVhuzKL46ubGILDpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX+1Q9Az6wQnGJ
 tX51SvUOttyQFq0LJSEsl1yId2IBjEB+naSf4eOy2Vku7s7bu66GbP/3LGmOBuPvlDMDU7WslCo
 kYD6q7Wq/Gf/tpgL/Yox2eFz/ayBEN0=
X-Proofpoint-ORIG-GUID: 1fX0TnJyzFKAWZQZydvPBU1ejoIyJI6Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

A provider that applies its state in commit() has nothing to do in
set(). Allow such a provider to leave set() unset instead of adding an
empty stub. icc_provider_init() warns only when both set() and
commit() are missing. icc_node_add() marks the provider for commit()
also when set() is missing.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/interconnect/core.c           | 10 ++++++----
 include/linux/interconnect-provider.h |  2 +-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 4a88c8c298e2..4cc19f033224 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -304,7 +304,10 @@ static int aggregate_requests(struct icc_node *node)
 
 static int icc_provider_set(struct icc_provider *p, struct icc_node *src, struct icc_node *dst)
 {
-	int ret = p->set(src, dst);
+	int ret = 0;
+
+	if (p->set)
+		ret = p->set(src, dst);
 
 	if (!ret && p->commit)
 		p->commit_pending = true;
@@ -1193,8 +1196,7 @@ void icc_node_add(struct icc_node *node, struct icc_provider *provider)
 		if (provider->aggregate)
 			provider->aggregate(node, 0, node->init_avg, node->init_peak,
 					    &node->avg_bw, &node->peak_bw);
-		if (provider->set)
-			icc_provider_set(provider, node, node);
+		icc_provider_set(provider, node, node);
 	}
 
 	if (commit) {
@@ -1257,7 +1259,7 @@ EXPORT_SYMBOL_GPL(icc_nodes_remove);
  */
 void icc_provider_init(struct icc_provider *provider)
 {
-	WARN_ON(!provider->set);
+	WARN_ON(!provider->set && !provider->commit);
 
 	INIT_LIST_HEAD(&provider->nodes);
 }
diff --git a/include/linux/interconnect-provider.h b/include/linux/interconnect-provider.h
index c8034cfc1abb..523fc52f9e47 100644
--- a/include/linux/interconnect-provider.h
+++ b/include/linux/interconnect-provider.h
@@ -45,7 +45,7 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
  *
  * @provider_list: list of the registered interconnect providers
  * @nodes: internal list of the interconnect provider nodes
- * @set: pointer to device specific set operation function
+ * @set: pointer to device specific set operation function (optional if @commit is set)
  * @commit: pointer to device specific function that applies the state recorded by @set, called
  *	    after @set without the bandwidth lock (optional). It can be called before all nodes of
  *	    the provider are added. icc_node_add() and icc_sync_state() call it with the
-- 
2.34.1

