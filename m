Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208120;
	b=ceBuBa61WcLXb5NKyHcxDoxy21cfl0B1w4lLOlHQ5CM5k665HtG8Ud2cb3Rec6dR+hPY
	 XYkWocr3+L6LVaFpjoNUrN9lOY+NUBdff8KNNmOnBZGMTsm9ZNmmfTEtz3VRJ/GJYEYxm
	 u/k1w4CNi6hOHaq8s1cQtJ79E4sRaqUE8lxtrbs2ajtARzx+sHmlovt9JR1pdtnBGQBEC
	 7C2JvocyaXuz8TBNqEemyyNQKScc9FOonv9KOqosFF1blJeIZKL7LY0tSZMuD8C33AlY9
	 eVZkqJncEVYYTSUHqYGhgdK8OvH9xVzxepYKszeifl9vfna1GATxRM2MigGK2wQnuhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DRq8R9dAjcPo91tznbPTyt84IlkVIpuQYbY+bpr+r+E=;
	b=Gdqwfn8Gv2rT6NtJ6N5D/YIdCPFEBPr61xGxAzLEwLBZ3dMqwMVxJjfkX9mgg7zRsiuR
	 Ik3YsMe/TGAsx5+4ooq3iGw6b8qlr5wV54AItjpGCuqyZ8/5bwP3aijnbbygXpZSKFnT9
	 /ckn1TrJckUmbwCxtrC+fh8gwAWtOtzv2GUkRqnBvrjvvC2i6cMDqx8KtZU6lD0btjqc/
	 9GJQCQSzc90r6wKuHcitf4gcBi+P/739vdzQcuogulEUc1PlwMEtcWExWktb2Pe6cTmU0
	 2dEdiTKwnfH7w6F3ABWDPxrNfwMn4sNl5dfSXj/SmMxSA1WZFYCYvHGru9MhnqZZN2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="YxXhY/+4";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C9F606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 14:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C9F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YxXhY/+4
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b098d8ce5so259259285a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 06:15:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798208119; x=1798812919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DRq8R9dAjcPo91tznbPTyt84IlkVIpuQYbY+bpr+r+E=;
        b=YxXhY/+4o2L1zfnMu76L3O4DgkZd0Cn7AXVRAu2oMHmI6wc0mhfA86FxyBTC6zgq+8
         MvUQR9xWdIkZ0bq37mbHjxhV4Rjl9+zZNl1vAOMhKQDjo3vzWsga+1H4T2ObRhpsx/iH
         wtm9bQE/lBO3esPWP6Wpiawv3X4KRT9d4TJntq8+Ny2LR4JPU83V3eD2HZEvo45bdOj9
         2AlXBnNZZWvZqyv8bNqiK5zcmxeVSZsEQC2128ns/mfVZ3mi0gNvAJU2ptoc2sr0W8mN
         Zf41g2LcgBZdOdkmuT8BwONgTVo6RlF9X//DWmgYOHEStpbomPRS0q9ZqStSWk7yWscp
         IJAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208119; x=1798812919;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DRq8R9dAjcPo91tznbPTyt84IlkVIpuQYbY+bpr+r+E=;
        b=USypZk6UGIgpXvf49iS3a4L6tLzQjAvweiTh2zq1kgPn7KSoUHk90kJO8woH/v4W2s
         7Y86ckLx0wxEGr6MGFZMe6HDn4pM7M7fzOui9SrWLyxnIxlHz0VkZiDhYUsxH9SAiWfV
         Wmww1aNHdA9lyv1+4EHu+BKlxlqrtoIqJQiyk7B61gZo9nnmm6sHNzwcn/haKBybqIZs
         yEl1vj7bIIyD7tvBVpROYa/hzupvAFXwSgbvecX48XftEav1QQV9fKnpiE5qv5huFlc7
         bK7BU1Zf472Xh+fBtegKJcKp3vTZuVxwC5PBq/brZRRnPS8AUANpedN1+qUUyALODiYP
         UqXg==
X-Forwarded-Encrypted: i=1; AL+hErGnoUl8sHv6dWjwuOSJE89j3tVvfbj1c4HCSOC4OTJOBDqYlQEiUaW9W6Lc42GszbldoKDUzSb94k/jwIb+@vger.kernel.org
X-Gm-Message-State: AB4q+uGSAIcR1j7k8AoUyckJiOOUZh3t0P3IcaLdC07UFnkpQRfBYWrv
	qoMAJOr1jwAame7kDd+PnLRfCcrOaQ7sniRcE7aqvRQvX+sUrzj5JtbCo1ndgQkGbM0=
X-Gm-Gg: AZFdTZel6Bya9JFzBcQp7vGJZZd39BGV7FsytsVvl1ESiwcuSsDkeUWAdsPzZYD9aX0
	JnQx3TeXxJoHtC7IYJcrjqz4VcwjEPobUKLDi+etyCIUbcWbkr2g6zSo+kjXzupN2kZkIod8qpE
	sdMEQJDxMjW7ibv9ZPomTI5tmfJrX29noKtNiBPTzbyYqNJkVXqhSP8Glar+XFBnw97kaq4SXoN
	Vcq19j/RPS0SmmP6oNNrHkOLLvmlE3TqyENU3o/Qh4iub0y5aLqpUvWOqhrLp6yzqKfezqDkeHj
	2iTGkA/LGIJEsQLIf+7N4C8G6IppEpOGJwHNYPtyDzmdfH776rdEaQTzVd2kMAGW4rpMsMcVAsb
	qqgdSfEHJNx1gC0yExgsXqVjZ3flPpJWJgOi7phX+Ot6lbp6iIXI0n02cLZVnLUNX0ZVld9VOPd
	OrlimOxmw0gh1mT4TF4p1yKKbLkaGresrI5mjAIKROgAhH+FEEQ2OU1VjV+ddYARwdJk/m3Fi+5
	h+4PBGiBKYIJfXp6OfqQ1qSOf10QVs9qPJo3IFdlPJO4i48jl5GRhHHRYxLgIB75w3Ae4GLBQZk
	vYN6NjC9711JVKp5QQNapUFMYmHvnu9s5ADa7fA8jxM1Ubjn
X-Received: by 2002:a05:6214:c27:b0:924:3044:757e with SMTP id 6a1803df08f44-9249fc330fdmr203302266d6.5.1798208119041;
        Fri, 25 Dec 2026 06:15:19 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm27158566d6.11.2026.12.25.06.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:15:18 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Val Packett <val@packett.cool>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] phy: qcom: qmp-combo: fix DP-only orientation flip timeout and pipe_clk warning
Date: Fri, 25 Dec 2026 09:15:05 -0500
Message-ID: <20261225141507.27527-1-lnicoara@thinkoid.org>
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
Content-Transfer-Encoding: 8bit

Flipping a Type-C cable 180 degrees after a 4-lane DisplayPort session
on Snapdragon X1E80100 (Dell XPS 13 9345) reproducibly triggers a PHY
initialization timeout followed by clk_core_disable() and
clk_core_unprepare() warnings on gcc_usb3_sec_phy_pipe_clk:

1. qmp_combo_typec_switch_set() runs before qmp_combo_typec_mux_set()
   while qmp->qmpphy_mode is still QMPPHY_MODE_DP_ONLY, and
   unconditionally calls qmp_combo_usb_power_on(), which always times
   out polling PHYSTATUS on a DP-only PHY.
2. On timeout, qmp_combo_usb_power_on()'s stale err_disable_pipe_clk
   path disables and unprepares qmp->pipe_clk (which now belongs to
   qmp_combo_com_init() since f546912bcac6), causing the subsequent
   qmp_combo_com_exit() to double-disable it.

Patch 1 removes the stale pipe_clk disable in qmp_combo_usb_power_on().
Patch 2 reuses qmp_combo_reconfigure_phy() in
qmp_combo_typec_switch_set() so orientation flips honor
QMPPHY_MODE_DP_ONLY.

Tested on v7.4-rc5 on Dell XPS 13 9345 (X1E80100) across live
180-degree Type-C cable flips in both directions (reverse -> normal
and normal -> reverse) with a Dell U2720QM 4K60 DisplayPort monitor:
zero PHY initialization timeouts and zero gcc_usb3_sec_phy_pipe_clk
warnings. Build-tested at W=1 on linux-next.

Best,
Liviu

Liviu Nicoara (2):
  phy: qcom: qmp-combo: drop stale pipe_clk disable in
    qmp_combo_usb_power_on()
  phy: qcom: qmp-combo: reuse qmp_combo_reconfigure_phy() in
    typec_switch_set()

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

-- 
2.56.1

