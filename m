Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408250;
	b=aoT7hek7/hN39WNgQKwGIj1EinrX6FUlBF2/QQIdM4mtspBRC9jUu3+uKiTQ0Bv6bOQK
	 I95JihY++WrMqSbWInyPufmwQ/gWKx1yzxNsXNLn7gcnNfyb98PKWY+yeLcPUBEMt8xGs
	 uqE1Bi30cIMPj9nGgIpXo+6HD/nlfHheQDm+ItTW34doyv4L845hCzwAdLTgpzSoHJfNC
	 t/CR4j0769DcU1MnCDqaIh7R5AJhaL0yLJaLKJ2PMbWUgMZBGYbdg2p3WfNygozrXEcpH
	 8ppoI1IomHdGZCt4ZfpME9bEs9JVgl7fbMq4eOFbPDGObIsov47kViM7a3J2A1H7i/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408250;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F1Lyzs67TKB7yUBiFxQfAF99MHuYvfNjl13EubDrR1Y=;
	b=WoU3UjCvraTfSnASOuT7thNGUHNDB9OK3CUiz2heu+Oo8u1xOK2HjxIo2N697st+KV1t
	 h2I5Ve2sPb+XIizQ5psnRlFmz1lPrkKM8nvGvwM7J6l+ZArKjR1MS5nB2dZNOu8QOG164
	 ey9L2UqMNLF2laaOHAIX5VOzmjzOQ97LWL3m9o4lq5mZzym5eykeBayrnfhBzNrXykVME
	 Ich+ZJiYajtM2ICr6m/SkKB8rDveFJJB5iAABZ8+sPWLIX0JBUYiQeQ/x8yvIwbfRVCk9
	 ijcHjRw2uuNx1dmWgaBlfhHZ9bs6Gnopxrue6CHcEwE3LnHPErbb8s5h1lkZ8RmkUVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfphhWyq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UNw/0iue";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DFE60A3815
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DFE60A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfphhWyq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UNw/0iue
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7gNw11573650
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=F1Lyzs67TKB
	7yUBiFxQfAF99MHuYvfNjl13EubDrR1Y=; b=WfphhWyqkBnbdPWbeEqVQMM3DT0
	9Sw1/8hDzu+jCqjHoNcpX3Kal6RSesH9SThOBQ+G8Tsas4lfcyc2L0fPt8JsQJi4
	GDpGBF3OqzGU8hHDMAI3nKK4GNPNBwrBZlo3VNhwdCcyJwPn3QykQEdpY8XJz9fW
	TBD2NX4sHAvHJwjOf/logtwujYF6kFXeefdSzruMrVkL/HDoat9zHoFfmka/ULbr
	Fw2bxYP9AZQradaqyfckBrIjlykMoJOrqC94NXPhBLUKnUDC1IufsQRWX4n0TdYj
	zwpn+v7qD0r/hcAdgybgp8KxwlpIH0e4Cw/KwBlJvs2+owiyMrz+afYu/yw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8upbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:08 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f017abc82eso501827e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408248; x=1798013048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F1Lyzs67TKB7yUBiFxQfAF99MHuYvfNjl13EubDrR1Y=;
        b=UNw/0iueyBM+ZNdyMJ5oPQCbVkkTjEOSG0x9r3f4utHU2wZTZzff2a7PyeHaWhW9Mq
         Qo6RGXF00b3ela8Qwix8oNw23EPJTVRmr4PEZiQU6AVfLQRKXUTeJnNT8EbwEh0Kicdf
         1R+jbCnCMC87xrS+NHoPkqUSVln+NiMdgg0FI3Y2MJQASupBpIRKI0H6ETDKAjxhIlKG
         9x86afvBM3klgkGXUMfrx0sBaRGak9KvosxZJvPNCHdpHUGFXB7FGiW4EAdneVaBmkTR
         9Lq1wD5oeuCEVpmIJN96Y3RyLJXlKKcHqV17W2U3Npkw7LlS/qDbJcTG6/hkeS6lWYHI
         JdHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408248; x=1798013048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F1Lyzs67TKB7yUBiFxQfAF99MHuYvfNjl13EubDrR1Y=;
        b=2PdJitMTCzeHVl8VBgF4JJtXGJ6X+241EcM5WfOFSv1MqGwIR+ckatuJOiF80BxI0l
         Z5YxZPUZc4tvFMXyCWFoDeKZw+CulWi/8oarXx/1xgG302mo0ptFFryiZs+Fqiik3ust
         JG2hMf2ocK6+9x6F0fAlieEdcvTnIphwRbg8bGTKMbdkb3NLPfX4KFPFnIZVd/ZoFIVg
         BsJRyTdx7aqaxXiXeU3Pz8KTqbzAYq4nDU6RLUtdQ2BRxhheo7Cw9po6KM96acJax/ZH
         g9SfaqW1qzG4nxHA79KjN4Yhdqv6g38BgVSS9lAyiUpyQY/tSwVQY5hBuwCA4MJB4SWn
         QIKg==
X-Forwarded-Encrypted: i=1; AL+hErFiH0ZMfqNCC0jQLU2JIM7LgjvgTFfEc+e1/+9XhxIRA9gMRYZnjVd/wHc9oysWGPZL02o5mRYtyigN8+Xv@vger.kernel.org
X-Gm-Message-State: AB4q+uHq3PBKVY3YD7aPFjgD95z8iq9tV4X0txdK6f50/H7TdCxER7Yx
	c/18/GiRfMRL194MaUYHHtT5i2pTW0ZHEHynOC4l4JFb4OMQNp1l+HjH5hhNDiLxhKjTqqyTV17
	NYSTq20oHUnrEZpsn/65NOyqNoxQCyXFiJDuZCHs7ONl2mmmAhx2o4MaS8EtvriC7Cz0C
X-Gm-Gg: AZFdTZd/HSWuaV9dqXiPv4HPaOvDo2tJ1rN/wxF0aPDHtabLR5wXKm+9iNCz5R5JkMh
	dBgO0gRExNx2SFjg4S7dLxTZFiYT23I4/Hk7xzR3pcUb3H5OXSN5BKujaK3pt2m7/uzhDz2Q2oS
	luSb+X9Yt+OeaAgrVZOhn4m2ftuEWKI7FUugkBkvyN2lHbke3hZJ/HiP84UIaBsnHAqXh4jlx/Z
	C1lQ+lnLg2uVIit/r1K9+ZyKzDJgpFJ04DJaxrasIMT4FI0/Yb2EJymR1IvMTS/tXOAVF9mfr4u
	eQX8lVeHpEsr+eqHYH84plYNOJ3ieWs7CUmW2rxFqjYeaZi4xUKZCCj4cmc3jcfV3rQY+zD/Cbq
	7STSl33QFEbQKuxW9cJzDgDd6JNk7lsQurTqLK+wawGTeWNg1vG++DIuu0BXIePiZ7t77J9sfRt
	s=
X-Received: by 2002:a05:6102:1481:b0:7cc:2c29:54ef with SMTP id ada2fe7eead31-7dbd03aa1a9mr873242137.19.1797408247931;
        Wed, 16 Dec 2026 00:04:07 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7cc:2c29:54ef with SMTP id ada2fe7eead31-7dbd03aa1a9mr873214137.19.1797408247461;
        Wed, 16 Dec 2026 00:04:07 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:06 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 16/25] ASoC: qcom: audioreach: send static cfg blobs to speaker protection modules
Date: Wed, 16 Dec 2026 08:03:14 +0000
Message-ID: <20261216080323.19893-17-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245f8 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=BfBHQSPiPVm9qB1HfTEA:9 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: Sb2YbiD0j5e-bW8M8J6PZO7i9P3JyhFl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX+f7WaIj9+8AV
 WYJpL6zCAjZN4nD+5IWI/H70wgnXJREQmFHfzb1rjmhPsMFz9ilnAQBmWoIuZyVBPjCi2lfAmdZ
 ME3UGaSeQqf4/N7Itdv2kIDbeFtrHBk=
X-Proofpoint-ORIG-GUID: Sb2YbiD0j5e-bW8M8J6PZO7i9P3JyhFl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXxorPmm+H0qFX
 ldFfMpG/XZbCh/JIgKak5Sly6Mw4kdWGCQTjYnw1gph8O14umq+9mEAjTlkS6EFgg8psroCvZr0
 TL5QZDwNruRTWIkD2mLh3U+mR2BhWxHSkb9Dt/gVRh7sZahGTahCse9u09gooP6Yx3mx1Konq7f
 85l7pHP3IkDBzfdY6csz/aEv+qLz1Drw128IbiD2XcH3ARNlZiodPNE5qXYHvr1ILzKt18J3E2r
 CNYWHvJvvjZbjXBAmP5pAUXSBMoBJJUKXlJPWJtsD1f/TBS66RZSdH1bNRMeSqWroiDCK40dfWH
 b5hSS1JlofTe7fCBy11vTJxueOAX2EhS/nVSH56ANabHMVUTeOrW7bsDHp+oSd1E4LyZ8i5lzKS
 WAEls9VV0iBFV+GKsiYGsP2ClYtoTz/K6V1/Pptwnxujb1543hTA9X1sNcSD6YUFr+7vBu5YMae
 UP3oQCjRPpf55o4y25A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection modules need tuning parameters from the topology
cfg blob, which is never sent to the DSP.

Send it once the module is configured, in small SET_CFG commands split
on parameter boundaries, with each payload padded to 8 bytes as the DSP
expects. Every record is checked against the end of the blob, and a
malformed blob is rejected. A blob not laid out as parameter records is
sent whole.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 154 ++++++++++++++++++++++++++++--
 1 file changed, 148 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index bce31501cb4b..19cbb6098fe3 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2026,6 +2026,142 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 	return rc;
 }
 
+/* Keep each SET_CFG small; a larger single parameter is sent on its own */
+#define AR_SP_CFG_MAX_CHUNK_BYTES	512
+
+static int audioreach_speaker_protection_send_chunk(struct q6apm_graph *graph,
+						    const char *tag,
+						    const void *data, int size,
+						    int chunk_idx)
+{
+	int rc;
+
+	struct gpr_pkt *pkt __free(kfree) = audioreach_alloc_apm_cmd_pkt(size, APM_CMD_SET_CFG, 0);
+	if (IS_ERR(pkt))
+		return PTR_ERR(pkt);
+
+	memcpy((void *)pkt + GPR_HDR_SIZE + APM_CMD_HDR_SIZE, data, size);
+
+	rc = q6apm_send_cmd_sync(graph->apm, pkt, 0);
+	if (rc)
+		dev_err(graph->dev, "%s cfg blob: chunk %d (%d bytes) failed: %d\n",
+			tag, chunk_idx, size, rc);
+	else
+		dev_dbg(graph->dev, "%s cfg blob: chunk %d (%d bytes) sent\n",
+			tag, chunk_idx, size);
+
+	return rc;
+}
+
+/*
+ * Walk the parameter records of a cfg blob. Each starts with the module's
+ * instance id and a param_size, followed by its payload and optional zero
+ * padding; a parameter smaller than a word may come without a payload word.
+ * Each record is checked against the end of the blob. With @dst, the records
+ * are copied there with their payload padded to 8 bytes, as the DSP expects.
+ * Returns the packed size, or -EINVAL if the blob is malformed.
+ */
+static int audioreach_sp_cfg_walk(const u32 *word, u32 num_words, u32 iid,
+				  u32 first, u32 *next, u8 *dst, u32 max_bytes)
+{
+	u32 pos = first, bytes = 0;
+
+	while (pos < num_words) {
+		u32 param_size, payload_words, avail, rec_bytes;
+
+		if (word[pos] != iid || num_words - pos < 4)
+			return -EINVAL;
+
+		param_size = word[pos + 2];
+		avail = (num_words - pos - 4) * sizeof(u32);
+		if (param_size < sizeof(u32) && avail && word[pos + 4] == iid) {
+			payload_words = 0;
+		} else {
+			if (param_size > avail)
+				return -EINVAL;
+			payload_words = DIV_ROUND_UP(param_size, sizeof(u32));
+		}
+
+		rec_bytes = APM_MODULE_PARAM_DATA_SIZE + ALIGN(param_size, 8);
+		if (bytes && bytes + rec_bytes > max_bytes)
+			break;
+
+		if (dst) {
+			memcpy(dst + bytes, &word[pos], APM_MODULE_PARAM_DATA_SIZE);
+			memset(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, 0,
+			       rec_bytes - APM_MODULE_PARAM_DATA_SIZE);
+			memcpy(dst + bytes + APM_MODULE_PARAM_DATA_SIZE, &word[pos + 4],
+			       min(param_size, payload_words * (u32)sizeof(u32)));
+		}
+		bytes += rec_bytes;
+
+		pos += 4 + payload_words;
+		while (pos < num_words && !word[pos])
+			pos++;
+	}
+
+	if (next)
+		*next = pos;
+	return bytes;
+}
+
+static int audioreach_speaker_protection_send_static_cfg(struct q6apm_graph *graph,
+							 const struct audioreach_module *module,
+							 const char *tag)
+{
+	u32 size, num_words, pos = 0;
+	const u32 *word;
+	int total, rc = 0, chunk = 0;
+
+	if (!module->data || !module->data->size)
+		return 0;
+
+	size = le32_to_cpu(module->data->size);
+	word = (const u32 *)module->data->data;
+	num_words = size / sizeof(u32);
+
+	/* Not laid out as parameter records, so send it as the topology built it */
+	if (size % sizeof(u32) || !num_words || word[0] != module->instance_id)
+		return audioreach_speaker_protection_send_chunk(graph, tag, word,
+								num_words * sizeof(u32), 0);
+
+	total = audioreach_sp_cfg_walk(word, num_words, module->instance_id, 0,
+				       NULL, NULL, U32_MAX);
+	if (total < 0) {
+		dev_err(graph->dev, "%s cfg blob is malformed\n", tag);
+		return total;
+	}
+
+	u8 *packed __free(kfree) = kmalloc(total, GFP_KERNEL);
+	if (!packed)
+		return -ENOMEM;
+
+	while (pos < num_words && !rc) {
+		int bytes = audioreach_sp_cfg_walk(word, num_words, module->instance_id,
+						   pos, &pos, packed,
+						   AR_SP_CFG_MAX_CHUNK_BYTES);
+		if (bytes <= 0)
+			return bytes ? bytes : -EINVAL;
+
+		rc = audioreach_speaker_protection_send_chunk(graph, tag, packed, bytes,
+							      chunk++);
+	}
+
+	return rc;
+}
+
+static int audioreach_speaker_protection_static_cfg(struct q6apm_graph *graph,
+						    const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "SP");
+}
+
+static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph,
+						       const struct audioreach_module *module)
+{
+	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
@@ -2078,19 +2214,25 @@ int audioreach_set_media_format(struct q6apm_graph *graph,
 		rc = audioreach_gapless_set_media_format(graph, module, cfg);
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION:
-		rc = audioreach_speaker_protection(graph, module, cfg);
+		/* Seed the module with its static config before any runtime params */
+		rc = audioreach_speaker_protection_static_cfg(graph, module);
+		if (!rc)
+			rc = audioreach_speaker_protection(graph, module, cfg);
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
-
 		break;
 	case MODULE_ID_SPEAKER_PROTECTION_VI: {
-		bool vi_armed;
+		bool vi_armed = false;
 
-		rc = audioreach_speaker_protection_vi(graph, module, cfg);
-		vi_armed = !rc && cfg->sp_op_mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+		/* Seed the module with its static config before any runtime params */
+		rc = audioreach_speaker_protection_vi_static_cfg(graph, module);
+		if (!rc) {
+			rc = audioreach_speaker_protection_vi(graph, module, cfg);
+			vi_armed = !rc && cfg->sp_op_mode == PARAM_ID_SP_VI_OP_MODE_CALIBRATION;
+		}
 		if (!rc)
 			rc = audioreach_module_enable(graph, module, true);
-		/* Roll calibration back if static_cfg or enable failed after VI armed */
+		/* Roll calibration back if enable fails after VI armed */
 		if (rc && vi_armed) {
 			audioreach_sp_close_vi_run(graph->dev);
 			audioreach_sp_finish_calibration();
-- 
2.53.0

