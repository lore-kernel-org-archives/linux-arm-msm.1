Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980027;
	b=GYYNtmRa3T2CRCND2EzswVw82pVQTcfn5Esl9zaI/XmBalXwQrTf+zQBkNSykYbTkXpJ
	 EsBPXse1KRfnyVCIxUxQvlrP/oLx0fyo3wlMv6uXZE+inJF+GZrHdhXXIO7ureh91dtrF
	 53mZXYhEZSHQ2hKLPSpS1RkzcSJQFNrSzsMbON69B0tGi/BDE8FDgz5ewSjWz2SpkPd8F
	 LI/1k9p2JwP+W7fMq3xnZtd1Jhot56w77yTSHZnBId9xQcFgFsy01zkATLeW8yzqN3mVV
	 VwrDVm4j6KkwAE09DY2HliSDGbhNMkDwCcuX90MWLHGSuy0LGE8ZUQceWmN/G1QaM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
	b=zM3ASy0o8cC0As4qnyUPOS8y/XUpyBrPwIFjeA4+6QXTKgiZcweDMrmnCFl5IzgHS6cK
	 a1URAHzSxodfcycLzRiD1HwKPa6wFieRz+JR1PjlruGfJUqeO4tb+/ui6zB/WAAu5tPZk
	 kloJoqyAJzdrdBRJXuKxt+GLh1743cp2q0Xn+utA7AatG+vZZA9TH+vQZ9eq4x4AqQh/Q
	 Ct8tRN0OPQn2Z4V+2kC8fv0vppAufcpHMuM6Z30Ap73v/yRdwRhT5Y8yMhqKdmI0xcrRi
	 8xXEDSvaJDZOJ1cqecgq4dg1vrXZRjXrEUmLmhqa73WIACF1p4s1BrRYIam1n6Tkx4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+YBn5At;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0244D606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0244D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+YBn5At
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5272b99fabso93534766b.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980025; x=1797584825; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
        b=K+YBn5AtMOu1DiRxShGeWzWYXv1Hr1iyJKLG21mo3gV8eBC1BTGLHr9YiZfci5B3Rv
         5tfU2CXsWiIpbleH+Hso/E/aO8k6Ccqbm6k2t3UmDCbXIWnFlL9IbBcpJAUorD+U+Gdu
         FWfqOA8hukG8acMEOPDOQEw1j+e51rRQ7bt+M6BIfQ2ntPGGe4k13KyyZ4dtQglcNp1v
         aF5KdjMiq2jGrvtIftyUMMzvFwk2b4mlCm1mTL/F+LNHy+96Nnok3V9k/2wluAOezsIt
         3UEejNXHhUDt00KxxeODUDdo0cOUtvUnYjQvqPPduUnbjzIZo6cTJFCavCslRCqoClJX
         qhVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980025; x=1797584825;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9HZ8ecpnKUxOQ5hVtbxhklYu3aXhqqb9GRQpcOCe7Cs=;
        b=XducHnu31IlD93ASzeJoq8FPx30RUGafVs0h4mjkXuL2cTLhXP2x2nCU0EIhP4Kggi
         BoVzYGEIEHQTnoPgUIb56OXZAkNkA1LzZu6kTh3sA9xxjJvaatvWuD7e+JdytaaEERMS
         sUO612N6BUKqYIDQSi4jldDi5uiEeNC9QWi/te16aJ1Gp5HgqZejbiUOXWMk5qBCW0GW
         g6LkjjEUbZg5nMYlJFhXW5sgBGFuU75O7TWLEF8P0Q7XdHyIEAV3AgAyxyswQLhm98Ur
         0tSBogj5l+gNiEnI3it3Bt90ybP4Mrwk0LfIz2JdTScyYqX+f+Dh8AXLcIN7Cef9R3LJ
         BMYQ==
X-Forwarded-Encrypted: i=1; AL+hErECWQ5QC8MTtR4yiqCNv0hH7nyGkIJFbrg1fSN7mp0tQTnLHS8svzAglJnvlGhylWvznD64/X9xGlYtWG+F@vger.kernel.org
X-Gm-Message-State: AB4q+uE/aEEZbT0nhzAhGt1oVuJohSEUE/F+GfMBt9Qm7jCE9158AGOa
	KKN2rxpF05DEwt52dWVOYu55Jo+1heTWX0McP17JyYfC+2P/hhbxVsGq
X-Gm-Gg: AZFdTZcuHhd/n1Fo26qMUNtfRuNc41oW20vX4nOxVDKT7gi2yW1H8mO2S3Qw0JNxKmG
	pNvT4Xn1ZokqUQkOSgkkh93Wl+ufaE3hb9aF3TKBVeB8+QS6llZgC3IE9eZx4LbyuknPOGcng4j
	B0rdmquEG/VFs8xaExvl85ypYjNiULxatAqnx2KPIO7iNx9PObi6Cfw8V6HAFLxVchJ8HuZsTma
	F6kKaGwQW0ltOtw++E2TUbM8oPAjxz4w5pFVP3F82LDKIYowP6M2B5wwjIuvbNw4abP0UnI30zq
	Gf0G0s5eChHuODBuKx6G7nxObVIOIEU/HQV7ljamZEGBonm/augIr5bOdoAB526h3MpmbaKOsvr
	kmzRxs899e9WOpRCKIG+dINHAXFk5wD+4u9qFJbIWtZ9I9EdldvXcjt/G8HnmJCaVZmKBP/m4Oa
	xqU782s8ZIiit9RHV9gBYaU4lPXr3/K5ZSLYEerUdGcJ3Qn1eft/54i1+FQ7w2PSzYFw+/BVqN7
	iBCkpao/eKVDSYCMqAAzjlZioenmXaD6G4vxs1ttkkEMN4hV2Vu9XHqv2KkWEcpHfRT6SJUCbCB
	8fVGuEq4kbCbFHT4ByeNYwyLf4o++DbTRrOZEaLGEefpboXz1KatCftcMQxd
X-Received: by 2002:a17:907:9487:b0:c46:8063:220c with SMTP id a640c23a62f3a-c55d11317e1mr138667866b.11.1796980025245;
        Fri, 11 Dec 2026 01:07:05 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9bcsm58842966b.13.2026.12.11.01.07.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:07:04 -0800 (PST)
Message-ID: <58ccc345f46ca77b3fb875dcc3e83833b9cf63b0.1796979655.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Fri, 11 Dec 2026 09:00:45 +0000
Subject: [PATCH 1/4] usb: typec: qcom-pmic-typec: keep the sink attached
 across a Hard Reset
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

A source answers a Hard Reset by taking VBUS down to vSafe0V and back
while staying attached. The Type-C block leaves the attached sink state
when VBUS goes away, so TCPM sees CC open in SNK_HARD_RESET_WAIT_VBUS,
moves to SNK_UNATTACHED and starts over with a cleared Hard Reset
counter. With a source that ignores the sink's messages after the reset
this never ends: VBUS cycles every 1.5 seconds.

Set EXIT_SNK_BASED_ON_CC, so the block leaves the sink state on a CC
detach only. The downstream driver sets it for the duration of a Hard
Reset. TCPM tracks VBUS itself through the vbus-change interrupt and
already handles VBUS loss in the other sink states, and an unplug still
opens CC first.

Seen on a Xiaomi Pad 6 (PM8150B) with an Apple 30W USB-C adapter, once
Hard Reset is actually sent as such.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3..97eb452 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -670,8 +670,14 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		goto done;
 
-	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
-	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
+	/*
+	 * Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms.
+	 * Leave the attached sink state on CC detach only: a source drops
+	 * VBUS to vSafe0V during a Hard Reset without detaching, and TCPM
+	 * tracks VBUS through the vbus-change interrupt.
+	 */
+	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC |
+	       EXIT_SNK_BASED_ON_CC;
 	ret = regmap_update_bits(pmic_typec_port->regmap,
 				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
 				 mask, mask);
-- 
2.56.1
