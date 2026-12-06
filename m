Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562516;
	b=xM1B7ThDgfPOGyfvoQnmYE4WaGQJfF4u+PkorZUMjOn2MINfQWsqCCxgkduZiJnU+1Br
	 j9SjdMAPvEBAA8ttOSEp5Qp7MY9lIb8AF+rcuM8R3PRyXm24aJAUrkaCL1JFXbD/JoLxY
	 yi3MlF8qV37a7NljZcwOZe8AyZi/X5SzgNVjEfHOgaPs9RBB5cx8/KsUX9JUUIlODmuz7
	 0utUzgCYJVMJM5YIdipbE/YTmI0ZIyF6B/pil908YjA9i4zu+zQB4jmqnM0yXI+W+NkVV
	 jAjjRvVbnl3uEoeFsOTeRecy/5/wLqI5dJmhNnCn/FW8MeeSsGTd1N42Zu7lYStV62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+p3idjRz9ACTZRUnz67dkvb1ZeL0DrmGGw8KhomAGJs=;
	b=dWOHtkz2nEUrkoWswoBPFnQY4cNApxNjyhODZx+uljjcLtCu7UG2m0flISTEKxYi+om7
	 ldrxNQ8o1QIpQAuPQjjKaGWub5U0yXF54rijJdnylcbZIkzGrnHrV1p71GLO22MqTeK6Q
	 Ez+lClev4f13dU+dY2YQTzoS7nPhxRnwHEjaCps8IE3cZhB99rn/4rPKBSeksoTwcYfZK
	 P4KTqXPz9wSfeIXvAsr7Wb97qKU8Om724Wt+3xqrS3WI+F8qAO7d3HcS/o/lF5LSVaKgV
	 dR+tPhLPOdNOWS+qxjucIgrTodTmdt8AB6pXKe2lWxPuO1teU9WSdKEowtYUBsWZ+KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PY6vf9LB;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A73B606A33B
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 13:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A73B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PY6vf9LB
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38753d0732aso986552eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 05:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562515; x=1797167315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+p3idjRz9ACTZRUnz67dkvb1ZeL0DrmGGw8KhomAGJs=;
        b=PY6vf9LBGVOeOMph7iB6Csy8MmEBe0O2rze7TREGAjnITa4+6TNPLPXqTwAbc0H+Zu
         8gjCZH6VpdD61O42aFlJwBphEDD+7KCyL8/NhcAUkayTDJwr+UcDOx1McQZFzlKhzv7U
         fG1oM81MKta9yHUEbPIG8ylxi9m8fkjcv/emy4qhOURPqWiX1Yh0fX3jYYsyS0pNzQJV
         fJc9hH1Pqax4RbNGcKDOy/2vUY4YLZm1f7pJsGSvwEzwJRJa4a71PuGc4F4hUbXGz70v
         HRv2zxmlfvWJCkhvfUr5hS+X2nt8OmALjfQ1ggDJCBJ1iDW43kUFujlj3eJdTu2wvYju
         kjBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562515; x=1797167315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+p3idjRz9ACTZRUnz67dkvb1ZeL0DrmGGw8KhomAGJs=;
        b=0EayBH65Zim/SrnhGBd//7ViR3utpTsecl/6cY73Zi7UM9egBkUAgdJlO4z6eZ7J6N
         DgWlcUUrgmTVnyYeQtzSGfNdYYrkxIuUyztJiFSiZ34jRKctPe8sL9ta/xm7S7pqNrn3
         M6gWa7uKUqg5AUtzKdEU5KvDBobpPBhg8q1rxbwKdmFIlSwzemEFH0KHfen4zAqzsAYe
         876/d3JPLwWzzKZLC1KzePKew89j1UFZBcz+M4UzJS1xsVwaaAkbl8ZSYT80j40TBY4t
         +PdQALAiQeTX81RQLRyE87DH1nlwh+febk0az+BZ6AevCvFR5LeJvnEsswAF7LG53WXF
         wrGw==
X-Forwarded-Encrypted: i=1; AL+hErFXt4wX95xSzyNSOv32OzJz2Qw9nahQGGnZ5jhbC5TxDiOKHFYpoTfnHeyHlAQhVrqc1mg7t0kD+E/WY+bG@vger.kernel.org
X-Gm-Message-State: AB4q+uF9nBIBRoPgMRKpSrqsUSu+t6k3PbIvDZ7eEzdVmRZdKH+knrDJ
	ANB4rsTEHAtA1sn/5Y3rpQo9hMiL6OtgOLYrVQGQpRj/1qzrAcoysiY=
X-Gm-Gg: AZFdTZf+S+qpdRaWRqt8w0d36O3inL3eUwa1vkLTcWz1IXT8A6NrWyvkgAkpLwYS1mZ
	KrTPYsP7kEEp7Wbb4xGyNFszOvATjhDDY9och33I1wmctFD0Av4viH0hhk8OWXkXsOLaElr49Et
	4qaljKn41Nr3Ny70/E+DxSKCLnSIXahWmyTEBHJfN5h20iVAEhdvjcwYdewloj6TKYC9Fnb89qo
	AuplRaapplX9/vVYXmlJYQ7LR1/qP6zsevwtVo80yPQ9WII29PudKv9dO0jnM8S1pFQZE+wMD1o
	+hVADaAkSI1VobBEJ2SFXa6SaM05t8nngeQoCy36w2JxV7bz2mhgIkidfrW3Pm6/ssFApJiQlXa
	8PSjrf+Lp5H9rQtQF0wtOQHp2x4QdREpM4ao+xhyEAtzCK2VyuBUJirAOy0tFS5WXFYMMMwNftz
	jxp4n97tm1kwIHdmziva+voo48aTnbN5Y1zTiNQk/8yoQifyGe50UMn8iwv2OJYdsEWfaLaytrD
	8qaSh5HC5DIy5QO8EU35Wk2jA/+9YYEBiNL5a3o4yWxHscNeiJZKyLTjTybUKYz4dEg/wxSKIvM
	dVl21sCECKquut6tq60prjlwFYZ9M+5lnn14yvG7Qn+G
X-Received: by 2002:a05:7300:d0b0:b0:387:5482:9e1d with SMTP id 5a478bee46e88-3875482a737mr6922907eec.36.1796562515289;
        Sun, 06 Dec 2026 05:08:35 -0800 (PST)
Received: from localhost ([2a09:bac5:3fae:7eb::ca:21a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm31429378eec.5.2026.12.06.05.08.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:08:34 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Hui Peng <benquike@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: qrtr: ns: reject BYE from local sockets
Date: Sun,  6 Dec 2026 18:37:49 +0530
Message-ID: <20261206130812.245186-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204034736.44740-1-muralikrishna2444b@gmail.com>
References: <20261204034736.44740-1-muralikrishna2444b@gmail.com>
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

Both points in the netdev Sashiko review are right; I can send fixes as
separate patches. A peer that claims the local node id now leaves its
entries listed when it goes away (before, its BYE wiped every local
server); that needs checks in both qrtr_node_assign() and
ctrl_cmd_new_server(). The remote BYE and DEL_SERVER spoofing predates
this patch; one way to close it is a send-side rule in af_qrtr. Mani,
does any userspace still need to send to a remote control port?
