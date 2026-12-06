Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565134;
	b=IwODfwrNXyAGH5sALXUCrJKA6MKmar7/ux9rDWA8LBJWaQlh451S7Qbj9gpE3qdOHVwh
	 2/lV0Nh7AEZP+CYIiYFi2Qzx+5rb6KcUBAuyQws8hggvPwZeyuqNafJ9cIFAJVAl2Y1hZ
	 hfBGvQq+xjs6j3FqgJpza6xlClAp28e9G+f44klbPQcIuI2GgkaJJSMGaIkEKwXS7rHTL
	 S66wqcK/k8eKf/jsyqX7Vy54bIKg7MoPeFRKV6ea1Kr5OcJ2eMlUvXl8uZdkBRDgIk8/X
	 OX2gswv1i+rXwCtvO2RdbHxK42m70vYLHUkI2BXcU2RBbAI8m/tgC+XMGt4NtfzEkqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
	b=G1R653If8L7Y0CqrSOmackcqN2ipQWV4+3k5k9T3gEQCIwLi+nCnEiHQQryKrftwbHUH
	 UbgCxqUrM9AMax9VsQj1zOUDi5PrEbvpDzuXKMtC+C8fFwUfQS7BlpeT3yZ291DrRP7nR
	 93YQfynmhmsCoFFJBXJGy49UH1ZI9ER9M6anOQHHXGjdKc7+A7zg2SdpZfpVYUGWk3aEV
	 oZbKlVUIn3XRUwapfk5fmnzaLVdmgFqZzmarKOrtgkmy71gZVR4SjnV11cgkH9+1OPkzl
	 OL4dnnQydkQ3CAP+JCf4twj3EukuyXkT+uoYilVgCpSgRDH2CWntJ/Mh5PEK5BLK4xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bju68uDJ;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDE2606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 13:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BDE2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bju68uDJ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so350491666b.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 05:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796565133; x=1797169933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
        b=Bju68uDJlkrLCQ5X6sc2oN/aEKZxBPaBliiJijuqn2svjGfm/yQpBdi2Bo0/9UV1EG
         SMA+IRMqiK+aMH94ZEx2Wz/k/ymY0kUSJAERT19x9pNu1BfvCzeqF16wsUs8fs/icq0p
         muaUVgql9+FJBeXHsunvp5JsHKx1qhadXsU7ROSaCeu6hW+78ITl1jGfCRqr9h/B4u5q
         3B20mPL3R3jRvuQPrw/AxhdoJn8z0S7NOYNklVgaE6CUfsSNJh1ULm5GKzQkaA9ofnRG
         r91A7YJsQlRzZrncE3fVbNdhMObIq9DDxpwHJDFp5EIh4ja9vEC1FEkyjUzD3YcDj6D7
         aWxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565133; x=1797169933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5D6SHiixSRkUTGTYp+OVZPiqyP5C/J1QJJ43NXm8MLM=;
        b=bLJ6cI9XaKuadToIcx3dAplWsURCfjaGBeZ2xontEXTyhTLvxaul6s2n6whUss6Ws3
         /1xnpvvF785gl/AcHRu/vK12jEx8jQ7gFaiIKWG6iINcxWv8yDChgI9Royk26bkUq6MJ
         x9oWn3hKqdXHAtDwOEZD9wC2cs/0OoM4xfMDqH7iCgkLUlsHcO3+9sZ5bv3UT5NKjTlt
         O+gxHkmkzUnK+frlUG1RlL+K8N8GewWzVIWinZQHK3aGmIS4AEml3xgmmGQWdK3TRQXc
         NRVz1sbE8qL5LZsbPuDkIVNCrpWPtslG+qetUAmmikEx4viqM6wytB6HDwr/1QKl9TmY
         OtTQ==
X-Forwarded-Encrypted: i=1; AL+hErF3OXnT8ddxRvaruqrwVsNFIYLnl9yqCKEAhH7fHDA0RRFb1rGtmr9YBM1XTchSDCp0brUUslwR0memxVw6@vger.kernel.org
X-Gm-Message-State: APuU4Z8DCRR5a7dXfsPRPMdgFekBGGXb61l25gFtEPvZeT3YcrZ9u8eQ
	6TtR2Gw7JlyeebtwhDxrEvbSzCY5HZsp2M6sK5oJNLHxe9Cmal+xn9ItVKfM1+sjNQ==
X-Gm-Gg: AZFdTZfeknHkXkkQQzWo/rVzceR8W+ac5Yz9VOHaW6DcQTd+AJEalD7THDsF0NcXmS+
	cDneXzljX86IQq/tLBszO7i2rzOdwpCsQjxwDbvwZvwVo2xuPRcY+fI3o1M2ZauEZjIu0n2iTnx
	96qDZdErM7LAiyBFYE/hCl/LYsH8c1sDtNVmppaCYNZkzgTYWgD9K5sncLCoSy/6d1f5rQTygY4
	2Rb14Y4lTGklk3BJKqnQkUJqmo2R4GwMEDdivpRTcOBs7Go5lAx3WsfbwQeYg75Yo3EPDItNZ13
	bpx2kRhIKbwDXr/9rBFZbIOaQgQKyonFJfUebOupDoH57Wq3/NWrm3HSird3zaMqOgXdBCNcKE8
	+RACBJwSIYhb2Jwiri+ep5uK3Vyb0ZhQqh7vdRLjykjXPA9PesB6qKYkEhQ2r2zODHe1nvopMZ0
	uLo9TMsrtA8Fi/C90iSLwj5edGrcF/8V2L/vSki6VAmFrRdTBCgUV1wEGHVCoCqhQVQsUKss+sy
	sfGllOTWKCLm1Jqbaiit+iy5a81LR83KuserMY7Ylr6Bnv782kWVdjBJ2nKQsHJLsjS6eNdBPZ4
	e9yVc1C1JHl5cc7o6He57Hopc1wY2tEYZslAuEWXFLS8VdO0/GdJp2HESa86i6E7wnbGa2oleFz
	S/NQ5V1Mj1i0/IPJXdpqf3DkAckLqt6HXhNHKwWaMXtzXeWBneMamuh7QnMSvIIbaxLdwOV+431
	5sjUHuHIEGthExDJYd2HwvgI0sEFYEwn+vrqMQnUAHSEbp5JPCepUV/opbhsYQQpOr57hFSBipY
	0m1NNBEe5rE+p6Uii5XzKEzfknX8RJQ8bZL3ryZDL+K6KQ5oXsMH3i0eoPdlB2wR+wwMf8pwrbI
	zoDWT3QdcFsf4odLhtxAfMF0LCNh3Ckz5PCC/w9CplemT/9KeRHG3S3+XfF0xQ4P
X-Received: by 2002:a17:907:3ea0:b0:c50:aa10:d888 with SMTP id a640c23a62f3a-c52624bf93fmr405566266b.40.1796565132916;
        Sun, 06 Dec 2026 05:52:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff98b.dip0.t-ipconnect.de. [84.175.249.139])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm338142166b.43.2026.12.06.05.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:52:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: lee@kernel.org
Cc: amitk@kernel.org,
	thara.gopinath@gmail.com,
	rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	priyansh.jain@oss.qualcomm.com,
	lina.iyer@linaro.org,
	edubezval@gmail.com,
	quic_rjendra@quicinc.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 09/10] thermal/drivers/qcom/tsens: Drop __init from ops init callbacks
Date: Sun,  6 Dec 2026 14:52:10 +0100
Message-ID: <20261206135210.3803328-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203195529.3063246-10-lee@kernel.org>
References: <20261203195529.3063246-1-lee@kernel.org> <20261203195529.3063246-10-lee@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 03, 2026, Lee Jones wrote:
> Drop __init from ops init callbacks

On an IPQ8074 board (Xiaomi AX3600), unbinding qcom-tsens and binding it
again through sysfs oopses at init_common+0x0 on 7.3.7. With this patch
backported to 7.3 (the eight callbacks that exist there; 04/10 and 05/10
are not needed on that tree), five unbind and bind cycles complete and
all thermal zones read sane temperatures after each bind, with nothing
in dmesg.

Tested-by: Julius Bairaktaris <julius@bairaktaris.de> # IPQ8074, backported to 7.3
