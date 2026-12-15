Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347404;
	b=nLARQ4ldnmPEULXfb2DOV2zoh4Z2kndlDuzXQFYquIqUi11Uz95fWHKQrV/Ydape1NkT
	 Hf0Lk5vr9U+MZ47f5aCjvSPZrFPtjlKGXBEfHmzbz7at9I9mMlro4XngPh9pWpSDTuvfL
	 dBkeP2/CFnEULQgbRiDH1jWkmQ1/qHQyTiFe0rUEmBLBVOehJuBHIxphEWotig5raC46d
	 NR14S1c9SAWBVVHcRrVbQQG0INwWNULFjbh4mcNTHQx25Bf1ShAiANJckj+0ekDL+DaIz
	 qsM9duhxUOEjP7JeVgvb63ehHgjq+MIiR/Xr3Ks/okxgNTy8sXoCqgpebCPljBslBhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=QwEzi8eZPjCmuMmbH97Sd1/QvriN6VJTV4tOUEJc2iA=;
	b=RM36B51gGxPc20Rtb18IEf1PrD8IUaqDoOTWzLeqiEfuQvRJ8/f6E5uugNUNVbjfPVSp
	 OGpCSEo32S0xXbQdrKg4AmiZvn2wDAqqnJaDAPLzc9XAq3mn8x6ecTGqVGszQLA50C86v
	 4CDKaESp/jKxq9aRUbibKwOtM4OBxtz9HdTDpaa33aAQUgJGM1AGbXV/aIrdiaUSbW3nl
	 yOLxbIdLmLJFCkLvUg04CgfWkHCeOA+clU47SF5egZSVDzrvnxujYP6PtsIE25akbJ0IE
	 77fzli0SO22BUsjYwhCy4mIvrwzZu7dnGie7cJTeNb+wAKvWdrI0qeDS+NjgGMp/7sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeSxsrs3;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CA1606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeSxsrs3
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c554563b826so174446666b.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347403; x=1797952203; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QwEzi8eZPjCmuMmbH97Sd1/QvriN6VJTV4tOUEJc2iA=;
        b=QeSxsrs3Ei4B5L9PbL4p9zlp6oVzEPlh+v+KoKqSCrPyJ8chPRZPBLz8gOzXyQlJh2
         uh+/tOHtx+JsgWQQzyzbvBw5YePBpChkL3EwPOs3fYLiVpdCVAhQiEkGEek8aVnD0Cln
         HElMmM/HYQfwo5k5mPvpTUbmDS6WnxWMrnulm0PeGueWFVlKhzso0aZxmc5ko8Rvt9QW
         psxKDXPes3dSqDTDWNSjSwOY+OSPpRMZEZ4hfKUvP5R1+oaDMOoFmbXOhMliS/bPlLfi
         Nedqj9pB9tsk4S5QfdMipuSlfpS4C8jn9Vy+6Xq0cccC9ytG8tPeXuFf7Eu6yJamDcE8
         ftDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347403; x=1797952203;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QwEzi8eZPjCmuMmbH97Sd1/QvriN6VJTV4tOUEJc2iA=;
        b=ewkYHNKJ6OEXPPEivF++kjm+czbg394fInc0b4qdsNYjDXzLoSyq52J4R0gR+EOOeF
         Bcaoh2Qasq/9VT9dL64BgOjGPLs6HeD2+X1KZjUJR/5rVBvmU2VA0Sea7LJeKepbBDio
         yCMQ6193GkLj3eCiM1BYlWjZ0L+bbKOdxf6LQo/HBxh6ue12zzit2vFSUNFhZMhTNNiY
         Fu9jADLkls00jEP3fdq36sXRGi7ktNReqfkWRR0dbPpySybfxCuukyOa61I2qcDU1wp6
         h5HnpoIP2EzJxjjA8EpJBPT8BsUaGmi+Z2nRDA2hA0Wr7TD+Eu4ewu8cgdA35k5Aqmgs
         3gDw==
X-Forwarded-Encrypted: i=1; AL+hErGp2IqkcxupL1me5p2L+xuKOLGadS9ZMBvnVwC/PCyLxIv7wnbFQSfJZqm3yajrj0xm4fFXoIVVt95ISEcE@vger.kernel.org
X-Gm-Message-State: APuU4Z98AiAmz89GMQswFNrYSC4arIqDtkCYEb9L8WlLwKnXNlO40xFl
	cK5lNSZm5Ql9dyCB1ftqlRg9Iz5eESq4FkCG01N1uwEnLkNymcVrKVsE
X-Gm-Gg: AZFdTZcuv4LbazJYoieCwHPwmQkmrMx5EDJhsZkddW5r+80l0ezY6bqHytAyylMRmv9
	p33IcORC1w4vF19NjZ7prkcIFiaywdsJOD/O8eeVHnhVmA/X9QepJdrpnDX/Ikq5nJiQlxi6AAi
	rvsTJDkXcPOV5DpY6cDoUeKVl/UGPGfRZdud+px0jbOYn74vITj2jkkAsvfIi9tHwF6Eq4cjQLR
	QWZT61qSiKCWwpaINT5S7rTkGLAGLH7L236p1Q5qR9mdqiOZ7KPW/CG8YzQmEeGRFwvH+cGNY8X
	aWqqBvvC0f9ZY+XZS8TuGrP/g1cmu2dMfqvhtszHmFV0TtvvODmjKbENbLeM9A8XmFTpYdKSUDI
	NaHgTp8ElG03tUv+77DEvHvlhHoaVcmInP14vFEw4PC4QikZ2FHryi7wq0rm8Oi5KrNHNnW+E3D
	YqQOJKziWD9yjBLnatDSNi0ypChE9Al+O9Cw3sYIeA1rQIi2ufPL0ld0zbg/yNPcRoLYJXsxPi4
	b8EQMU0+rmHpd+WuGT11XYF8wE/e6TWmtxfv7+Ez/0kruDoU2HjLCZCrjEapq1Ag6uZeSN9+NXR
	NHfWcj8t7j7DbN1LGk4WehUrw0szpqZ8kC01X5w7tFbBhwBGzw5/wQVw491ens/5F0jz
X-Received: by 2002:a17:907:b054:20b0:c3e:2224:1b86 with SMTP id a640c23a62f3a-c564b29c8ddmr168791666b.2.1797347402710;
        Tue, 15 Dec 2026 07:10:02 -0800 (PST)
Received: from [127.0.0.1] ([104.28.225.250])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f8989sm70724766b.14.2026.12.15.07.10.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:10:02 -0800 (PST)
Message-ID: <dedb194e606ff21520ac596c5c40e8fc29ddcd21.1797346316.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Tue, 15 Dec 2026 20:09:47 +0500
Subject: [PATCH v3 2/4] usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as
 Hard Reset
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
    Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
    Neil Armstrong <neil.armstrong@linaro.org>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

qcom_pmic_typec_pdphy_pd_transmit_signal() selects frame type 1 for both
TCPC_TX_HARD_RESET and TCPC_TX_CABLE_RESET. Frame type 1 is Cable Reset
(TX_CONTROL_FRAME_TYPE_CABLE_RESET, defined but unused); Hard Reset is
frame type 0, which is also what the downstream qpnp-pdphy driver sends.

Every Hard Reset therefore went out as a Cable Reset, which a source
ignores: when SinkWaitCapTimer expired, the sink sent two "Hard Resets",
gave up on PD and stayed at 5V. With an Apple 30W adapter on a Xiaomi
Pad 6 (PM8150B) the adapter never cycled VBUS before this change (no
vbus-change interrupt) and does after it.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 435e07659..07eedf280 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -199,8 +199,8 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
 	else
 		val |= TX_CONTROL_RETRY_COUNT(3);
 
-	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
-		val |= TX_CONTROL_FRAME_TYPE(1);
+	if (type == TCPC_TX_CABLE_RESET)
+		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
 			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);
-- 
2.56.1
