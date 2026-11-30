Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078436;
	b=5G5iISgAjeeaT5L3IMhQax3MKML310WSmgm7VZX8F3j62MxeSl0rEZ34FRUX4yD37k2m
	 0YS8P1HI2GcuKPVNfNU7wGrVK8sNyTw9WlaTNLmEGEU8RaqPcxU1VA5XPO0Fe+UF4mtH5
	 Y7blG4q3CaCe2KyjZ3WHQIKvmJEShSGlzRLB9kYzLDy2wps/HMYjWvowIiy/ULo/anhoa
	 hxH64K5Oc+W6rWvY1+jpdBtcalZzK+LN+qDH8DxE4JeRLV+yMVzK5lhstPmLC5Ysca9vQ
	 ydVqZp90H7ikVuJWLoUOFddXHLZqSjytNswG3r65yrroPv8rppzdqyRpuKPmtXErL/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ef623tSo4X6H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=;
	b=xHmP0DmG4bLLPrt5tQm02LEc/XKCkN65hMPZPPVeomNRlW2QPLf5/8kw04/vzG++pkwb
	 KPNJvg09fx54QU0rr76EN3bkHxD6ExrRg+bdaW3xxvHI6efbWtntnYPnc3KjOZisskeam
	 ptZT71vf0AqjzyTuJq5Y+d34INQb8paE+0Cifvwrqjs1o0dhlQfHLTvobRtsjkxvsstb8
	 Y1SiFQDJO3ufKIg0cykWffIvj5zhCwgmg773sHJ65k5rDHWCyHBYYD8SZEOCO2Uj0eboQ
	 s1e0ZeC+5Sl3gAoCGTZbcRqLqHHnC8XTFQ6aWcdOfGqOXWfPcSh8sJCBcGh1k5gKGLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ny30Y8Im;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXgv2bS8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1F0606A32A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1F0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ny30Y8Im;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXgv2bS8
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDEs2820221
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:40:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ef623tSo4X6
	H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=; b=Ny30Y8ImajJnmCMied8asSoEok+
	zSOsw8uyg04c9Jf4HMr7pLq3u4H9ycx2VMjWD/qRMNJw7Tthzk0u88x7J35QWRnn
	wIBaMmC/wzwS6zLmetg5egeJ3pdoASQ4DUD8N9A41UuFF5WUQogy097IBJLLR2dV
	MBumbFYt9ifPN+a2IwZftIwO9LJbrSdfNdsA6NAYv3ZGdTF7eHkqZOc2dGweceyt
	6D5ia3URrvXEvUTLQWRW52SR+2xMV41wOpfg/h+bpzWGVgUhB1ilLScvAsmD3Nk0
	tBSbABW14YHyMOUZTm4QXEZbPrWLo9dAcrMe1DL9OK3bRy652fYzOSXfPMw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dtxjm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:40:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-944138ed63fso1128506685a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796078434; x=1796683234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ef623tSo4X6H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=;
        b=XXgv2bS8mevxCJ2MdCneZ2W9TeoXP97oFO320qy//BduodXTkyzaDU/xZK6DsE/ayU
         6oJq06qm4qXNGJ1N+7vm8OOb2ujc2PDQnGBUMVr0uNVEs2thZSrDkjdAE/n8fuSMtE5g
         Ili1DdZEjPGfDXRY08kxjExjKhTLU3N1RvS/NSjXGCvSwnNNmLRw2RmleG/lJT2olteE
         NrMCy1bMm9nkG4wr+BDiQfFopEGoeIndSWqtoWlzmMfzzHhhcs5xMD+5Wy062YKJp3uG
         NuMmwgjLJ4937Dt41q0iSQsjTgl6+SWYNaw1SsDevIPDFZMzfqA2Uzu9jMTy3JHZFZ2u
         o4DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078434; x=1796683234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ef623tSo4X6H0rnDBcJVrJp/9tWX2ptSRHwmcDp7nZ0=;
        b=S2dAWL/4GuVp4jl3D9XW8AOJ9AZ64mvigCQHveLRn4JmXiwn6eNBhb46oXM4m/jWsE
         QN0fkSy7RYzLWOULohn9YOZitCGA4EHNYFG2K9z/uK/hSQhBl7Fl4zFbXkANOTBWXX/F
         YrKO99rkgFaZ0jEte0RWJI3I+xUcWk+jkX+IliOw9Kbp0cFzCQAEft3yr3SvhM6FR4n+
         1gMmbw1KRvZAyWnA8+F+FM78mlh+0Xtz2kM1TW4eJEUbC01qAkB/XsdJXjTVK49M4i4Y
         sibn8OsmHQiEOmc4ymMJGi3RZgFDd++LYyD5YqlMkqdvYggv+nHJRxbiqL/ofjXG/5kO
         7Qow==
X-Forwarded-Encrypted: i=1; AL+hErHwY2FxN91hyoLpkvCIhUfUx9FMFJ1s/dIgEIcDJryvxoH8ExJbH5JpUA05ovI6yvEbtgEEzOPCl1Hza+2s@vger.kernel.org
X-Gm-Message-State: APuU4Z+1vw9PdoVByxEl9nqu7xXNS6htO1YGUw+1a6lsed7fW2F0T49n
	CfZKcYfvvsT/dQrpKUubnDX4cxah7cgob4gXGHRLn0XAioXgxoN0HBvh+G3f6oWr0Yexd5J9ri2
	k+MM+ZTDPgrzoaxFJtW+ZzdUscShseuXNy35i59G8F0lm//Nr46a6w+BoefvKevvtN/nx
X-Gm-Gg: AZFdTZf8nilsQKRR3cIxxV8cAY1HAeYD6c7c+uOwVIM8Y+0af/l2lMfV5k3QocdzfX1
	z2YqEX8g3H1KddRljyfQ5KYQzB+A1yvQK20hGFGJkwqS6+AHNffrlIQue/fj126YquHfYvZokf+
	8KTXgKrdefLQPzYRWXf5lC6vn4F4YTj7fTYOu/qhjSJsYDzXB1e5nmtY63CROkr9lmcT5wA0iA2
	q4/rPBMym+MFibnDOeaAqCBzUesP2AFKURNzrx68u/1exONJaabLcp4hkFiPRY59MhZQaL+M+Qt
	ARfcHPLeOdJ1b0YZ13u4dSkLRIHwyszhn5CXRqBIFtUKoMGNqWlIFa03aOXQVXnBobABe7/NEjh
	cu+4XuJRxL/kmCr6iA6UdJHNQTqVEx79R9/UiMIcTuM883bkx6YThhQnHxwXym0fB
X-Received: by 2002:a05:620a:2844:b0:943:b019:f011 with SMTP id af79cd13be357-949ba9b3e47mr6860204185a.28.1796078433922;
        Mon, 30 Nov 2026 14:40:33 -0800 (PST)
X-Received: by 2002:a05:620a:2844:b0:943:b019:f011 with SMTP id af79cd13be357-949ba9b3e47mr6860199985a.28.1796078433420;
        Mon, 30 Nov 2026 14:40:33 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm66697503f8f.1.2026.11.30.14.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:40:32 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Mark Brown <broonie@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] ASoC: qcom: sdw: use multi-direction stream lifecycle for prepare/hw_free
Date: Mon, 30 Nov 2026 22:40:18 +0000
Message-ID: <20261130224018.20359-3-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: AMKZTy1vVMly71s0VynY1myXo3-B-8Dd
X-Proofpoint-GUID: AMKZTy1vVMly71s0VynY1myXo3-B-8Dd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX8e8CTkRHZGAJ
 2wqdn2jePPKLNrszKFiVqkyqQv4GP6Nm4dH+ihjZF/qPCQd7TyjF/YG5l2/Hgo167R0LOhbCq/T
 WjS78LE+7i7jtGEtZILMopya+Tq0sCaIeuu+5pDJQjrWbuZPCZsNA7pPrpR1eDWAnldPeJRxdZi
 DgewjA6NQpn++wyMMps0ySFQWvxUOq60Scrh3aRsNe5QFuEGfS5w+AZBsuGdvoKtGgkag6TwlrI
 Yr3/lqBSoLVww7uHd+JWOvIXLLgU38sZFVHM00xzOL5b3UQAzX997QAIK5Hrj8KXfFwqIYHrBLb
 AVkPN0kmR7i4HUexpZtAs3w3mVr1hj+Xe7WZXXRlb9F0QvOwOV0tArkhkTi6BbGSA+RtVYpNzpr
 nRundKpb9ku1HZv8O/5ZKE3cwjQ14mhkkGYTXiBxJRuc795q5A9ckCrKdLi73nnSyNZezBw43U3
 w3QXYLx1X3Cnd9HuZDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfXw4Dnb3t8Ashi
 hi3GNT5wLfGTFUKVhvleXM2NyezTECbQXIY0FetVVaqoqdAFgNvxpSISwKzPeYdobbT3trBt3V8
 cMm/NsTh7LgCCm/siIKP52RJgOUSew4=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0dfb63 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=_esJVPoJreZ_Vt4M-eoA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300091

Replace the open-coded per-direction handling with the multi-direction
stream lifecycle API. Single-direction and multi_direction_codecs
dai_links go through the same path, and the hand-rolled rollback is
gone.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/sdw.c | 113 ++++++++++++++++++++++++-------------------
 1 file changed, 62 insertions(+), 51 deletions(-)

diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index 82f1c47a788c..1ddb6c3fbc0a 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -203,26 +203,50 @@ int qcom_snd_sdw_startup(struct snd_pcm_substream *substream)
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_startup);
 
-/* Prepare+enable the SDW stream for one direction. */
-static int qcom_snd_sdw_prepare_dir(struct snd_soc_pcm_runtime *rtd, int dir)
+/*
+ * Build a multi-stream covering every direction runtime that this
+ * dai_link uses.  For a conventional single-direction link the multi-stream
+ * holds one stream; for a multi_direction_codecs link it holds both
+ * directions.  The lifecycle (prepare/enable/disable/deprepare) is
+ * driven through the multi-stream API in all cases.
+ */
+static struct sdw_multi_direction_stream *
+qcom_snd_sdw_build_multi_direction_stream(struct snd_soc_pcm_runtime *rtd, int dir)
 {
-	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *sr;
+	struct sdw_multi_direction_stream *md;
 	int ret;
 
-	sruntime = sdw_find_dir_stream(rtd, dir);
-	if (!sruntime)
-		return 0;
+	md = sdw_multi_direction_stream_alloc(rtd->dai_link->name);
+	if (!md)
+		return ERR_PTR(-ENOMEM);
 
-	ret = sdw_prepare_stream(sruntime);
-	if (ret)
-		return ret;
+	sr = sdw_find_dir_stream(rtd, dir);
+	if (sr) {
+		ret = sdw_multi_direction_stream_add(md, sr);
+		if (ret)
+			goto err;
+	}
 
-	ret = sdw_enable_stream(sruntime);
-	if (ret) {
-		sdw_deprepare_stream(sruntime);
-		return ret;
+	if (rtd->dai_link->multi_direction_codecs) {
+		sr = sdw_find_dir_stream(rtd, dir ^ 1);
+		/* Skip if no slave registered at hw_params (e.g. VI off) */
+		if (sr && sr->state != SDW_STREAM_ALLOCATED) {
+			ret = sdw_multi_direction_stream_add(md, sr);
+			if (ret)
+				goto err;
+		}
 	}
-	return 0;
+
+	if (!md->num_streams) {
+		sdw_multi_direction_stream_release(md);
+		return NULL;
+	}
+
+	return md;
+err:
+	sdw_multi_direction_stream_release(md);
+	return ERR_PTR(ret);
 }
 
 int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
@@ -230,6 +254,7 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct sdw_multi_direction_stream *md;
 	int ret;
 
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
@@ -245,32 +270,24 @@ int qcom_snd_sdw_prepare(struct snd_pcm_substream *substream,
 	 * accumulated resulting in Click/Pop Noise
 	 * PA enable/mute are handled as part of codec DAPM and digital mute.
 	 */
-	ret = qcom_snd_sdw_prepare_dir(rtd, substream->stream);
-	if (ret)
-		return ret;
-
-	if (rtd->dai_link->multi_direction_codecs) {
-		struct sdw_stream_runtime *sr_opp =
-			sdw_find_dir_stream(rtd, substream->stream ^ 1);
+	md = qcom_snd_sdw_build_multi_direction_stream(rtd, substream->stream);
+	if (IS_ERR(md))
+		return PTR_ERR(md);
+	if (!md)
+		return 0;
 
-		/* Skip if no slave registered at hw_params (e.g. VI off) */
-		if (sr_opp && sr_opp->state != SDW_STREAM_ALLOCATED) {
-			ret = qcom_snd_sdw_prepare_dir(rtd,
-						       substream->stream ^ 1);
-			if (ret) {
-				struct sdw_stream_runtime *sr =
-					sdw_find_dir_stream(rtd, substream->stream);
-				if (sr) {
-					sdw_disable_stream(sr);
-					sdw_deprepare_stream(sr);
-				}
-				return ret;
-			}
-		}
-	}
+	ret = sdw_prepare_multi_direction_stream(md);
+	if (ret)
+		goto out;
 
-	*stream_prepared = true;
-	return 0;
+	ret = sdw_enable_multi_direction_stream(md);
+	if (ret)
+		sdw_deprepare_multi_direction_stream(md);
+	else
+		*stream_prepared = true;
+out:
+	sdw_multi_direction_stream_release(md);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(qcom_snd_sdw_prepare);
 
@@ -310,7 +327,7 @@ int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepa
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
-	struct sdw_stream_runtime *sr;
+	struct sdw_multi_direction_stream *md;
 
 	if (!qcom_snd_is_sdw_dai(cpu_dai->id))
 		return 0;
@@ -318,19 +335,13 @@ int qcom_snd_sdw_hw_free(struct snd_pcm_substream *substream, bool *stream_prepa
 	if (!*stream_prepared)
 		return 0;
 
-	sr = sdw_find_dir_stream(rtd, substream->stream);
-	if (sr) {
-		sdw_disable_stream(sr);
-		sdw_deprepare_stream(sr);
-	}
+	md = qcom_snd_sdw_build_multi_direction_stream(rtd, substream->stream);
+	if (IS_ERR_OR_NULL(md))
+		return 0;
 
-	if (rtd->dai_link->multi_direction_codecs) {
-		sr = sdw_find_dir_stream(rtd, substream->stream ^ 1);
-		if (sr && sr->state != SDW_STREAM_ALLOCATED) {
-			sdw_disable_stream(sr);
-			sdw_deprepare_stream(sr);
-		}
-	}
+	sdw_disable_multi_direction_stream(md);
+	sdw_deprepare_multi_direction_stream(md);
+	sdw_multi_direction_stream_release(md);
 
 	*stream_prepared = false;
 	return 0;
-- 
2.53.0

