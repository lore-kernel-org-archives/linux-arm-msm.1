Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130953;
	b=Z3A+AC6ceGDcVY/dixKdA07p1tHfBjsK99Mi91SurCVQu2auCYjkqUriev+0cEwx18E3
	 KPeth5VXmvFUHWN8pN/Mg5Bl2iGdzCr/AekoGVvU1oQIJBZWo9tFMCulHSQtxCcHe7pES
	 4xZTUK6ah9GDrJt9h1LB/pDSTEBsfJrM1iBHPrrtEfaISlRwH9ST2SrZ42Ggln9gfL207
	 PcIKAfrdyt2bLnOdenQlWinEGS7It5+SsG2T2Q4nOExsJuoyl0yBY1NkRUaCGSiCBBrE9
	 4cOIrw7hjP38UvjrOOnvZ81B2SsuXJzry0nYUGlNqsMzXRFmYKJXEN6vgdypolcxdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type;
	bh=bx0Mqheqlib8uUZSEMU5QPSWY9fFgv3kVt0KC+pcEHo=;
	b=WzGs90RR5V/U8YUgHmbJEXwqPyXNctJBcuYGxehc8/xipjqAMH8Ms0iC0utXJGdU/Hgb
	 i73vk4mVN/hawmglKHVjYMHBENVNcG/CPAzdJbGKeU0Gj904qw7Pr6Z1l/MWiVgqErjpT
	 uah2ZRiv7tBl/s6jL662by8EPXFAfNcjQUANhnvCrlqYcrgd1R7bRxF3vtWB4yoM6wa8J
	 HKVoAz8TeLEv8Ud9w7Q1VHAGBlTsll5H7mdtoqzYffCOmJ7otGF15HLxNg1jUisUU4HX5
	 sNbRJoEgwzvOYTB1FkzoyctQRG5ZWAEkNq4pCWhjDL3V19vBDv7Y0Jyc9gVCKvVoPTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=ZKk8WS09;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1076F606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1076F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=ZKk8WS09
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so71384935e9.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130951; x=1796735751; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bx0Mqheqlib8uUZSEMU5QPSWY9fFgv3kVt0KC+pcEHo=;
        b=ZKk8WS09rgg30SdRAFJqjHrdRLKPRhXowvGjbUhLXuivr7tUDjuzCdL6hhSpI6tDfN
         fLC9thMtuoMBv/NEDSpX3VPePQidTaiha9ZzB7eaEMJ87PY8LMd5G6b6btuZU1UCU/tB
         kPCPVMVTfIL+FjJu0WPbCGt/Q/pLW+z7HnCA0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130951; x=1796735751;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bx0Mqheqlib8uUZSEMU5QPSWY9fFgv3kVt0KC+pcEHo=;
        b=WkrGWaLf6yvBXYKp1BWj5h9lEpmgJReWN+MPeTJNFwnxk+l9GJ8DZHw2g3ah9u5ye1
         iVm2HZrOH/XkO13egRkyCeiSOJKTBKg6SxLcNM8gwUrQLztiSeRUmHUyfaLW/DtnnTIi
         CUXDsEFyGXVRY2CHCvJ/sYumjidMPo5MC3sQGKzvfhocDLcHHmNhTcqYhRyuK/ArGJIe
         bmpwabCBI86WAcvXGJoWPksTOObvnmlBiabk+6o7hZ8XQmQY7b4yenIsf8cZeaulRfQi
         xQFAHiHbCJZXtQ/kqneVF+Vnl4Fd7KSlv2rkWBdtTQ2216oAj9H4dvi80ioTPj+Zeiym
         4NHA==
X-Forwarded-Encrypted: i=1; AL+hErGBjtm74xfIHoY3lYuj8SrPZ8hJv7BmC2uvQUcywZH7NwPyFp9Bq+vKoWYfx4SWd5AtUs5ujKLRsSb9723L@vger.kernel.org
X-Gm-Message-State: APuU4Z+5wgTj50HvrterpTiPa/6Qo14Ba8hAFxi7TlgDq+1cSZYlXTXE
	spK2HGYnTnQ4smt0UrFkTHSm4pFtcsrBwI738yMy/jT9qqV5Rnam3+xxC4HyysW2HZDZCFJLxek
	2dAe7O6bloglU1fPbEcHJSx0Xb9swr/1zY7g3sbuZFMdM3KQSDpHA42JMQXEs
X-Gm-Gg: AZFdTZebeSuGKx99rIDowjLXf4LEJsfOMMw0HBykfbbrXNEPZJ2bq/9UpS/Pm9vRSIi
	m3H9N3ty3e7xYrR9qmrDIf0P2PX3JrXCc1TUmxRbMR0SYRNp9TdtHh1mZqu8YlOR4mKtnRN1Bz0
	1C7WcYPrp/t4vzrb7FF55kXk910WY0FKS6bnPlraidVeX8XAi/07oHAwtuSgvHaLcFT9fWh2zat
	S2891jNRge05X5a6xpffWzlzM7neHbQ1RxvmB+hzsqMSqlUgmuZgoRkiBWdTLOiBY05XxeAcKE+
	cMx2xD0HqS99P7wXEdAMs+95lhobwjNURl86Bz9gyiL/ds4fQWSKH6j6oNObY2Hcbzti+I8tJdX
	cQhysYM6ttmmWyzDTjKJh9ZW35UPHXVLzMUJEjA4UHuvF7K8gTO5QpDWGPimulqXN2rvfLSZkMR
	ot84lh4Rebgqx+kw2TpetgegVnqvSfQT7H8+xc2BT1T5Thufl6hH8IH3Wn/AH6dp6evOLtdsIiC
	v4G76fJh4OsxOq7DPGGitdcGILoC1x5ExWHsN8xnCwa7zYzCNZfACF7tf/uKlxAFa5x9VaiOG+W
	q6EBrsbgaAwk1bQSBjKOjQXwYZFYi9eiZkBZfeewlu2zVlwwR2S+eN+aror2Cw==
X-Received: by 2002:a05:600c:4504:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bb887fc396mr746646805e9.3.1796130951453;
        Tue, 01 Dec 2026 05:15:51 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1133656765e9.10.2026.12.01.05.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:15:51 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] ASoC: qcom: q6afe: do not report the unvote response as unknown
Date: Tue,  1 Dec 2026 14:15:47 +0100
Message-ID: <20261201131548.161908-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

q6afe_unvote_lpass_core_hw() sends
AFE_CMD_REMOTE_LPASS_CORE_HW_DEVOTE_REQUEST and does not wait for the
answer. The DSP acknowledges the request with a basic response, which
the callback does not expect, so every unvote logs

  qcom-q6afe aprsvc:service:4:4: Unknown cmd 0x100f6

This happens each time an LPASS codec macro is runtime suspended, that
is after every use of the codec path.

Accept the response and ignore it. A failed unvote is still reported
through the status check above the switch.

Fixes: 55e07531d922 ("ASoC: q6dsp: q6afe: add lpass hw voting support")
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 sound/soc/qcom/qdsp6/q6afe.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6afe.c b/sound/soc/qcom/qdsp6/q6afe.c
index 4f7b706c77b5..4b2620cb9c4a 100644
--- a/sound/soc/qcom/qdsp6/q6afe.c
+++ b/sound/soc/qcom/qdsp6/q6afe.c
@@ -1038,6 +1038,9 @@ static int q6afe_callback(struct apr_device *adev, const struct apr_resp_pkt *da
 				wake_up(&afe->wait);
 			}
 			break;
+		case AFE_CMD_REMOTE_LPASS_CORE_HW_DEVOTE_REQUEST:
+			/* nobody waits for the unvote to be acknowledged */
+			break;
 		default:
 			dev_err(afe->dev, "Unknown cmd 0x%x\n",	res->opcode);
 			break;
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
